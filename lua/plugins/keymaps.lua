return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",

		opts = {
			preset = "helix",
			delay = 200,

			win = {
				border = "rounded",
				title = " Keymaps ",
				title_pos = "center",
			},

			layout = {
				width = {
					min = 20,
					max = 40,
				},
			},

			spec = {
				{
					"<leader>f",
					group = "Find",
				},
				{
					"<leader>b",
					group = "Buffer",
				},
				{
					"<leader>q",
					group = "Sessions",
				},
				{
					"<leader>c",
					group = "Code",
				},
				{
					"<leader>x",
					group = "Diagnostics",
				},
				{ "gs", group = "Surround" },
				{
					"<leader>g",
					group = "Git",
				},
				{
					"<leader>w",
					group = "Windows",
				},
				{
					"<leader>u",
					group = "UI",
				},
				{
					"<leader>t",
					group = "Test",
				},
				{
					"<leader>r",
					group = "Task",
					icon = "▶",
				},
				{
					"<leader>s",
					group = "Search",
				},
			},
		},
	},
}
