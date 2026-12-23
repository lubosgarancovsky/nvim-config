return {
	-- Icons
	{
		"nvim-tree/nvim-web-devicons",
		lazy = true,
		opts = {
			default = true,
		},
	},

	-- Noice
	{
		"folke/noice.nvim",
		dependencies = {
			"MunifTanjim/nui.nvim",
		},
		event = "VeryLazy",
		opts = {
			messages = {
				enabled = true,
			},

			notify = {
				enabled = false,
			},

			lsp = {
				progress = {
					enabled = true,
				},

				override = {
					["vim.lsp.util.convert_input_to_markdown_lines"] = true,
					["vim.lsp.util.stylize_markdown"] = true,
				},
			},

			presets = {
				bottom_search = true,
				command_palette = true,
				long_message_to_split = true,
				inc_rename = false,
				lsp_doc_border = true,
			},
		},
	},

	-- buffer line
	{
		"akinsho/bufferline.nvim",
		opts = {},
	},

	-- Status line
	{
		"nvim-lualine/lualine.nvim",
		opts = {
			options = {
				theme = "auto",
				globalstatus = true,
				component_separators = "",
				section_separators = "",
			},

			sections = {
				lualine_a = {
					"mode",
				},

				lualine_b = {
					"branch",
					"diff",
				},

				lualine_c = {
					{
						"filename",
						path = 1,
					},
				},

				lualine_x = {
					{
						"lsp_status",
						icon = " LSP:",
						color = { fg = "#ffffff", gui = "bold" },
					},
					"diagnostics",
					"filetype",
				},

				lualine_y = {
					"encoding",
					"fileformat",
				},

				lualine_z = {
					"location",
				},
			},
		},
	},

	-- Keeps current scope at the top of a screen
	{
		"nvim-treesitter/nvim-treesitter-context",

		event = "VeryLazy",

		opts = {
			enable = true,
			max_lines = 4,
			min_window_height = 20,
			line_numbers = true,
			multiline_threshold = 1,
			trim_scope = "outer",
			mode = "cursor",
			separator = "─",
		},
	},

	-- Search & replace
	{
		"MagicDuck/grug-far.nvim",

		cmd = "GrugFar",

		keys = {
			{
				"<leader>sr",
				"<cmd>GrugFar<cr>",
				desc = "Search & replace",
			},
		},

		opts = {},
	},

	-- Markdown
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = "markdown",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons",
		},
		opts = {},
	},

	-- Aerial
	{
		"stevearc/aerial.nvim",

		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons",
		},

		opts = {
			backends = {
				"lsp",
				"treesitter",
				"markdown",
				"man",
			},

			layout = {
				default_direction = "left",
				min_width = 30,
			},

			show_guides = true,

			filter_kind = false,
		},

		keys = {
			{
				"<leader>cs",
				"<cmd>AerialToggle!<CR>",
				desc = "Symbols",
			},
		},
	},

	-- Task runner
	{
		"stevearc/overseer.nvim",

		opts = {
			task_list = {
				direction = "bottom",
				min_height = 10,
				max_height = 15,
			},

			component_aliases = {
				default = {
					"display_duration",
					"on_output_summarize",
					"on_exit_set_status",
					"on_complete_notify",
				},

				default_vscode = {
					"default",
				},
			},
		},

		keys = {
			{
				"<leader>rr",
				"<cmd>OverseerRun<CR>",
				desc = "Run Task",
			},

			{
				"<leader>rt",
				"<cmd>OverseerToggle<CR>",
				desc = "Task List",
			},

			{
				"<leader>ra",
				"<cmd>OverseerQuickAction<CR>",
				desc = "Quick Action",
			},
		},
	},

	{
		"nvim-mini/mini.nvim",
		config = function()
			require("mini.move").setup()
			require("mini.ai").setup()
			-- Leave s and S to Flash.
			require("mini.surround").setup({
				mappings = {
					add = "gsa",
					delete = "gsd",
					replace = "gsr",
					find = "gsf",
					find_left = "gsF",
					highlight = "gsh",
				},
			})
		end,
	},

	-- Vim motion improvements
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		vscode = true,
		opts = {},
		keys = {
			{
				"s",
				mode = { "n", "x", "o" },
				function()
					require("flash").jump()
				end,
				desc = "Flash",
			},
			{
				"S",
				mode = { "n", "o", "x" },
				function()
					require("flash").treesitter()
				end,
				desc = "Flash Treesitter",
			},
			{
				"r",
				mode = "o",
				function()
					require("flash").remote()
				end,
				desc = "Remote Flash",
			},
			{
				"R",
				mode = { "o", "x" },
				function()
					require("flash").treesitter_search()
				end,
				desc = "Treesitter Search",
			},
			{
				"<c-s>",
				mode = { "c" },
				function()
					require("flash").toggle()
				end,
				desc = "Toggle Flash Search",
			},
			-- Simulate nvim-treesitter incremental selection
			{
				"<c-space>",
				mode = { "n", "o", "x" },
				function()
					require("flash").treesitter({
						actions = {
							["<c-space>"] = "next",
							["<BS>"] = "prev",
						},
					})
				end,
				desc = "Treesitter Incremental Selection",
			},
		},
	},

	-- Persistent session
	{
		"folke/persistence.nvim",
		event = "BufReadPre",

		-- persistence.nvim registers no keymaps by itself (verified: no keymap
		-- calls in its source), so the session controls are defined here.
		keys = {
			{
				"<leader>qs",
				function()
					require("persistence").load()
				end,
				desc = "Restore Session",
			},
			{
				"<leader>ql",
				function()
					require("persistence").load({
						last = true,
					})
				end,
				desc = "Restore Last Session",
			},
			{
				"<leader>qd",
				function()
					require("persistence").stop()
				end,
				desc = "Don't Save Current Session",
			},
		},

		opts = {
			dir = vim.fn.stdpath("state") .. "/sessions/",
			need = 1,
			branch = true,
		},
	},
}
