local cfg = require("config.settings").load()

return {
	-- Themes
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		lazy = false,
		opts = {
			flavour = "mocha",
			transparent_background = cfg.ui.transparent,
		},

		config = function(_, opts)
			require("catppuccin").setup(opts)
			vim.cmd.colorscheme("catppuccin")
		end,
	},
	{
		"Aejkatappaja/cendre",
		lazy = true,
		opts = {
			background = "dark",
			transparent = cfg.ui.transparent,
			dim_inactive = false,
			italic_virtual_text = false,
			italic_comments = true,
		},
	},

	{
		"tiagovla/tokyodark.nvim",
		opts = {
			transparent_background = cfg.ui.transparent,
		},
	},

	-- Theme picker
	{
		"zaldih/themery.nvim",
		lazy = false,

		opts = {
			themes = {
				"catppuccin",
				"tokyodark",
				"cendre",
			},

			livePreview = true,
		},

		keys = {
			{
				"<leader>ut",
				"<cmd>Themery<CR>",
				desc = "Theme picker",
			},
		},
	},
}
