-- cmd+o makes the focused pane take up the golden ratio of its tab.
-- Pressing it again on the same pane evens everything out.

local RATIO = 0.618

local function contains(node, block_id)
	if node.split then
		return contains(node.split.before, block_id) or contains(node.split.after, block_id)
	end
	return node.block_id == block_id
end

local function first_block(node)
	return node.split and first_block(node.split.before) or node.block_id
end

local function find_layout(view, block_id)
	for _, window in ipairs(view.windows or {}) do
		for _, layer in ipairs(window.layers or {}) do
			if layer.kind == "tiled" and layer.layout and contains(layer.layout, block_id) then
				return layer.layout
			end
		end
	end
end

-- Every split between the whole tab and the pane, outermost first.
local function splits_around(layout, block_id)
	local path, count = {}, {}
	local node = layout
	while node.split do
		local split = node.split
		local in_before = contains(split.before, block_id)
		table.insert(path, { split = split, in_before = in_before })
		count[split.direction] = (count[split.direction] or 0) + 1
		node = in_before and split.before or split.after
	end
	return path, count
end

-- Nested splits in the same direction multiply, so each takes the nth root and
-- the pane still ends up with RATIO of the full width or height.
local function golden_resizes(layout, block_id)
	local path, count = splits_around(layout, block_id)
	local resizes = {}
	for _, step in ipairs(path) do
		local split = step.split
		local share = RATIO ^ (1 / count[split.direction])
		local ratio = step.in_before and share or 1 - share
		if math.abs(split.ratio - ratio) > 0.01 then
			table.insert(resizes, {
				direction = split.direction,
				before_block_id = first_block(split.before),
				after_block_id = first_block(split.after),
				ratio = ratio,
			})
		end
	end
	return resizes
end

rex.action({
	name = "golden_toggle",
	title = "Toggle Golden Ratio",
	run = function(ctx)
		local view, view_err = rex.session.view({})
		if not view then
			error(view_err, 0)
		end

		local layout = find_layout(view, ctx.block_id)
		if not layout or not layout.split then
			return
		end

		local resizes = golden_resizes(layout, ctx.block_id)
		if #resizes == 0 then
			rex.client.queue("pane.balance")
			return
		end
		for _, resize in ipairs(resizes) do
			local _, err = rex.session.resize_pane(resize)
			if err then
				error(err, 0)
			end
		end
	end,
})

rex.bind("cmd+o", "golden_toggle")
