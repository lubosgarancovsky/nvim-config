local rename = { workspace = { fileOperations = { didRename = true, willRename = true } } }
local hints = {
	includeInlayEnumMemberValueHints = true,
	includeInlayFunctionLikeReturnTypeHints = true,
	includeInlayFunctionParameterTypeHints = true,
	includeInlayParameterNameHints = "all",
	includeInlayParameterNameHintsWhenArgumentMatchesName = false,
	includeInlayPropertyDeclarationTypeHints = true,
	includeInlayVariableTypeHints = true,
}

return {
	{ "mason-org/mason.nvim", opts = {} },
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		opts = {
			ensure_installed = {
				"vtsls",
				"tailwindcss-language-server",
				"eslint-lsp",
				"prettierd",
				"css-lsp",
				"json-lsp",
				"lua-language-server",
				"stylua",
				"harper-ls",
				"yaml-language-server",
				"shfmt",
				"gopls",
				"clangd",
				"clang-format",
				"pyright",
				"ruff",
			},
		},
	},
	{ "folke/lazydev.nvim", ft = "lua", opts = {} },
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			"mason-org/mason.nvim",
			"mason-org/mason-lspconfig.nvim",
			"b0o/SchemaStore.nvim",
		},
		config = function()
			local schemas = require("schemastore")
			local servers = {
				vtsls = {
					capabilities = rename,
					settings = { javascript = { inlayHints = hints }, typescript = { inlayHints = hints } },
				},
				eslint = {},
				ruff = {},
				harper_ls = {},
				tailwindcss = {
					filetypes = {
						"html",
						"css",
						"scss",
						"javascript",
						"javascriptreact",
						"typescript",
						"typescriptreact",
					},
					settings = { tailwindCSS = { classFunctions = { "cva", "cx" } } },
				},
				cssls = {},
				jsonls = { settings = { json = { schemas = schemas.json.schemas(), validate = { enable = true } } } },
				yamlls = {
					settings = {
						yaml = {
							schemaStore = { enable = false, url = "" },
							schemas = schemas.yaml.schemas(),
						},
					},
				},
				lua_ls = {
					settings = {
						Lua = {
							completion = { callSnippet = "Replace" },
							workspace = { checkThirdParty = false },
							telemetry = { enable = false },
						},
					},
				},
				gopls = {
					capabilities = rename,
					settings = {
						gopls = {
							gofumpt = true,
							staticcheck = true,
							usePlaceholders = true,
							analyses = { unusedparams = true, unusedwrite = true, nilness = true },
						},
					},
				},
				clangd = {
					capabilities = rename,
					cmd = { "clangd", "--background-index", "--clang-tidy", "--completion-style=detailed" },
				},
				pyright = {
					capabilities = rename,
					settings = {
						python = {
							analysis = {
								autoSearchPaths = true,
								useLibraryCodeForTypes = true,
								diagnosticMode = "openFilesOnly",
								typeCheckingMode = "standard",
							},
						},
					},
				},
			}
			for name, config in pairs(servers) do
				vim.lsp.config(name, config)
			end
			require("config.lsp")
			require("mason-lspconfig").setup({ automatic_enable = vim.tbl_keys(servers) })
		end,
	},
}
