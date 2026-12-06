-- ctrl+h/j/k/l moves between Rex panes.
-- In nvim the key goes to nvim instead, which moves between its own splits and
-- runs `rex focus` at the edge (see nvim/lua/fridge/plugins/splits.lua).

local editors = { vi = true, vim = true, nvim = true }

local function is_editor(block_id)
	local process = rex.block.call("com.superlogical.terminal", "process", { block_id = block_id })
	local foreground = process and process.foreground
	if not foreground then
		return false
	end
	local argv0 = (foreground.argv0 or ""):match("[^/]*$")
	return editors[foreground.name] or editors[argv0] or false
end

-- Is this the only pane in its tab?
local function is_alone(block_id)
	local view = rex.session.view({})
	for _, window in ipairs(view and view.windows or {}) do
		if window.focused_block_id == block_id then
			local count = 0
			for _, layer in ipairs(window.layers or {}) do
				count = count + #(layer.blocks or {})
			end
			return count == 1
		end
	end
	return false
end

for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
	rex.bind("ctrl+" .. key, function(ctx)
		-- Returning false sends the key to the terminal. With nowhere to move to,
		-- that keeps ctrl+l (clear) and friends working.
		if is_editor(ctx.block_id) or is_alone(ctx.block_id) then
			return false
		end
		rex.session.focus_direction({ direction = direction })
		return true
	end)
end
