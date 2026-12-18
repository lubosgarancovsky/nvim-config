-- Single source of truth for diagnostics: lsp.lua must not call
-- vim.diagnostic.config() again, otherwise the last call wins silently.
vim.diagnostic.config({
	virtual_text = {
		spacing = 4,
		source = "if_many",
		prefix = "●",
	},

	signs = true,

	underline = true,

	update_in_insert = false,

	severity_sort = true,

	float = {
		border = "rounded",
		source = "if_many",
	},
})
