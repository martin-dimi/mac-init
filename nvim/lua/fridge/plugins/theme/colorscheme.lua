return {
	-- Follows whatever theme Rex is using
	{
		"reklai/colorrex.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			groups = {
				-- Same background for the explorer and pickers as the editor
				SnacksPicker = { link = "Normal" },
				SnacksPickerBorder = { fg = "border" },
				SnacksPickerTitle = { fg = "accent", bold = true },
			},
		},
	},
	{
		"rebelot/kanagawa.nvim",
		lazy = true,
	},
	{
		"webhooked/kanso.nvim",
		lazy = true,
	},
	{
		"sainnhe/gruvbox-material",
		lazy = true,
	},
	{
		"rose-pine/neovim",
		name = "rose-pine",
		lazy = true,
		opts = {
			variant = "main",
		},
	},
	{
		"sainnhe/everforest",
		lazy = true,
		config = function()
			vim.g.everforest_enable_italic = true
			vim.g.everforest_background = "hard"
			vim.g.everforest_better_performance = 1
		end,
	},
}
