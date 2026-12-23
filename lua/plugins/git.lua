return {
	{
		"lewis6991/gitsigns.nvim",

		event = { "BufReadPre", "BufNewFile" },

		opts = {
			signs = {
				add = { text = "│" },
				change = { text = "│" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
				untracked = { text = "┆" },
			},
		},

		keys = {
			{
				"]h",
				function()
					require("gitsigns").nav_hunk("next")
				end,
				desc = "Next Git hunk",
			},

			{
				"[h",
				function()
					require("gitsigns").nav_hunk("prev")
				end,
				desc = "Previous Git hunk",
			},

			{
				"<leader>gs",
				function()
					require("gitsigns").stage_hunk()
				end,
				desc = "Stage hunk",
			},

			{
				"<leader>gr",
				function()
					require("gitsigns").reset_hunk()
				end,
				desc = "Reset hunk",
			},

			{
				"<leader>gp",
				function()
					require("gitsigns").preview_hunk()
				end,
				desc = "Preview hunk",
			},

			{
				"<leader>gb",
				function()
					require("gitsigns").blame_line()
				end,
				desc = "Blame line",
			},

			{
				"<leader>gB",
				function()
					require("gitsigns").blame()
				end,
				desc = "Blame file",
			},
			{
				"<leader>gt",
				function()
					require("gitsigns").toggle_current_line_blame()
				end,
				desc = "Toggle inline blame",
			},
			{
				"<leader>gs",
				mode = "x",
				function()
					require("gitsigns").stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end,
				desc = "Stage selection",
			},
			{
				"<leader>gr",
				mode = "x",
				function()
					require("gitsigns").reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end,
				desc = "Reset selection",
			},

			{
				"<leader>gS",
				function()
					require("gitsigns").stage_buffer()
				end,
				desc = "Stage buffer",
			},

			{
				"<leader>gR",
				function()
					require("gitsigns").reset_buffer()
				end,
				desc = "Reset buffer",
			},
		},
	},

	{
		"sindrets/diffview.nvim",

		cmd = {
			"DiffviewOpen",
			"DiffviewClose",
			"DiffviewFileHistory",
		},

		keys = {
			{
				"<leader>gd",
				"<cmd>DiffviewOpen<cr>",
				desc = "Git diff",
			},

			{
				"<leader>gD",
				"<cmd>DiffviewClose<cr>",
				desc = "Close diff",
			},

			{
				"<leader>gh",
				"<cmd>DiffviewFileHistory %<cr>",
				desc = "File history",
			},

			{
				"<leader>gH",
				"<cmd>DiffviewFileHistory<cr>",
				desc = "Git history",
			},
		},

		opts = {},
	},

	{
		"chojs23/ec",
		cmd = "Ec",
		keys = {
			{
				"<leader>gc",
				"<cmd>Ec<CR>",
				desc = "Git Resolve Conflict",
			},
		},
		config = function()
			require("ec").setup({
				float = true,
				close_on_exit = true,
			})
		end,
	},
}
