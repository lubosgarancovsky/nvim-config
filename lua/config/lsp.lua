local function source_action(kind)
	return function()
		vim.lsp.buf.code_action({
			apply = true,
			filter = function(action)
				return action.kind == kind
			end,
			context = { only = { kind }, diagnostics = {} },
		})
	end
end

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("lsp_keymaps", { clear = true }),
	callback = function(event)
		local client = vim.lsp.get_client_by_id(event.data.client_id)
		if not client then
			return
		end
		local function map(key, action, desc)
			vim.keymap.set("n", key, action, { buffer = event.buf, desc = desc, silent = true })
		end
		map("gd", function()
			Snacks.picker.lsp_definitions()
		end, "Go to definition")
		map("gD", function()
			Snacks.picker.lsp_declarations()
		end, "Go to declaration")
		map("gi", function()
			Snacks.picker.lsp_implementations()
		end, "Go to implementation")
		map("gy", function()
			Snacks.picker.lsp_type_definitions()
		end, "Go to type definition")
		map("gr", function()
			Snacks.picker.lsp_references()
		end, "References")
		map("<leader>ca", vim.lsp.buf.code_action, "Code action")
		map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
		map("<leader>cR", function()
			Snacks.rename.rename_file()
		end, "Rename file")
		map("<leader>cS", function()
			Snacks.picker.lsp_workspace_symbols()
		end, "Workspace symbols")
		map("<leader>cL", vim.lsp.codelens.run, "Run code lens")
		map("<leader>cI", "<cmd>checkhealth vim.lsp<cr>", "LSP information")
		map("<leader>uh", function()
			vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 })
		end, "Toggle inlay hints")
		if client.name == "vtsls" then
			map("<leader>co", source_action("source.organizeImports"), "Organize imports")
			map("<leader>cM", source_action("source.addMissingImports.ts"), "Add missing imports")
			map("<leader>cu", source_action("source.removeUnusedImports"), "Remove unused imports")
			map("<leader>cF", source_action("source.fixAll.ts"), "Fix TypeScript diagnostics")
		elseif client.name == "eslint" then
			map("<leader>ce", "<cmd>LspEslintFixAll<cr>", "ESLint fix all")
		end
	end,
})
