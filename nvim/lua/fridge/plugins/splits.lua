-- At the edge of nvim, carry on into the next Rex pane
local function focus_rex_pane(ctx)
	vim.system({ "rex", "focus", ctx.direction })
end

return {
	"smart-splits-nvim/smart-splits.nvim",
	version = "^3.0.0",
	lazy = false,
	config = function()
		local splits = require("smart-splits")
		splits.setup({
			move = { at_edge = vim.env.TERM_PROGRAM == "rex" and focus_rex_pane or nil },
		})

		vim.keymap.set("n", "<C-h>", splits.move_cursor_left)
		vim.keymap.set("n", "<C-j>", splits.move_cursor_down)
		vim.keymap.set("n", "<C-k>", splits.move_cursor_up)
		vim.keymap.set("n", "<C-l>", splits.move_cursor_right)
		vim.keymap.set("n", "<C-\\>", "<C-w>p")
	end,
}
