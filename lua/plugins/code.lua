local web = { "javascript", "javascriptreact", "typescript", "typescriptreact", "css", "scss", "html" }
local formatters = {
	lua = { "stylua" },
	sh = { "shfmt" },
	python = { "ruff_format" },
	c = { "clang_format" },
	cpp = { "clang_format" },
	markdown = { "prettierd" },
	yaml = { "prettierd" },
	json = { "prettierd" },
	jsonc = { "prettierd" },
}
for _, ft in ipairs(web) do
	formatters[ft] = { "prettierd" }
end

return {
	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = formatters,
			default_format_opts = { lsp_format = "fallback" },
			format_on_save = function(buf)
				if not vim.g.disable_autoformat and not vim.b[buf].disable_autoformat then
					return { timeout_ms = 1000 }
				end
			end,
		},
		config = function(_, opts)
			local conform = require("conform")
			conform.setup(opts)
			vim.keymap.set("n", "<leader>cf", function()
				conform.format({ async = true })
			end, { desc = "Format" })
			for name, disabled in pairs({ FormatDisable = true, FormatEnable = false }) do
				vim.api.nvim_create_user_command(name, function(cmd)
					local scope = cmd.bang and vim.b or vim.g
					scope.disable_autoformat = disabled
				end, { bang = true, desc = "Control format on save (! for current buffer)" })
			end
			vim.keymap.set("n", "<leader>uf", function()
				vim.b.disable_autoformat = not vim.b.disable_autoformat
				vim.notify(
					vim.g.disable_autoformat and "Formatting disabled globally (:FormatEnable)"
						or vim.b.disable_autoformat and "Buffer formatting disabled"
						or "Buffer formatting enabled"
				)
			end, { desc = "Toggle buffer format on save" })
		end,
	},
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = {
			check_ts = true,
			ts_config = {
				lua = { "string" },
				javascript = { "string" },
				javascriptreact = { "string" },
				typescript = { "string" },
				typescriptreact = { "string" },
			},
		},
	},
	{ "folke/todo-comments.nvim", event = "VeryLazy", dependencies = { "nvim-lua/plenary.nvim" }, opts = {} },
	{
		"HiPhish/rainbow-delimiters.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		config = function()
			local rainbow = require("rainbow-delimiters")
			vim.g.rainbow_delimiters = {
				strategy = { [""] = rainbow.strategy["global"], commonlisp = rainbow.strategy["local"] },
				query = { [""] = "rainbow-delimiters", lua = "rainbow-blocks" },
				priority = { [""] = 110, lua = 210 },
				highlight = {
					"RainbowRed",
					"RainbowYellow",
					"RainbowBlue",
					"RainbowOrange",
					"RainbowGreen",
					"RainbowViolet",
					"RainbowCyan",
				},
			}
		end,
	},
	{ "windwp/nvim-ts-autotag", ft = web, opts = {} },
	{
		"catgoose/nvim-colorizer.lua",
		ft = web,
		opts = {
			filetypes = web,
			user_default_options = {
				mode = "background",
				RRGGBB = true,
				RRGGBBAA = true,
				names = false,
				RGB = true,
				css = true,
			},
		},
		keys = { { "<leader>uc", "<cmd>ColorizerToggle<cr>", desc = "Toggle Colorizer" } },
	},
}
