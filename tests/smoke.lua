-- Run from the config directory: nvim --headless -u NONE -n -i NONE -l tests/smoke.lua
local root = vim.fn.fnamemodify("tests/smoke.lua", ":p:h:h")
local fixture = vim.fn.tempname()
local function check_config()
	local ts = vim.lsp.config.vtsls
	assert(vim.lsp.is_enabled("vtsls") and not vim.lsp.is_enabled("ts_ls"), "Unexpected TypeScript server")
	assert(ts.settings.typescript.inlayHints.includeInlayParameterNameHints == "all")
	assert(ts.capabilities.workspace.fileOperations.willRename)
	assert(ts.capabilities.textDocument.completion.completionItem.snippetSupport)
	assert(vim.lsp.config.gopls.settings.gopls.gofumpt)
	assert(vim.lsp.config.pyright.settings.python.analysis.typeCheckingMode == "standard")
	assert(vim.lsp.config.lua_ls.settings.Lua.telemetry.enable == false)
	assert(vim.deep_equal(vim.lsp.config.tailwindcss.settings.tailwindCSS.classFunctions, { "cva", "cx" }))
	assert(vim.tbl_contains(vim.lsp.config.clangd.cmd, "--clang-tidy"))
	assert(#vim.lsp.config.jsonls.settings.json.schemas > 0)
	assert(next(vim.lsp.config.yamlls.settings.yaml.schemas))
	for _, key in ipairs({ "grn", "gra", "grr", "<Tab>", "<S-Tab>" }) do
		assert(vim.fn.maparg(key, "n") == "", key .. " unexpectedly mapped")
	end
	for _, key in ipairs({ "<leader>qs", "<leader>ql", "<leader>bb", "<leader>fb", "<leader>cs", "gsa", "s" }) do
		assert(vim.fn.maparg(key, "n") ~= "", key .. " missing")
	end
	local found = false
	for _, autocmd in ipairs(vim.api.nvim_get_autocmds({ event = "BufWritePre" })) do
		if autocmd.desc == "Format on save" then
			found = true
		end
	end
	assert(found, "Missing format on save")
	local formatters = require("conform").formatters_by_ft
	assert(formatters.sh[1] == "shfmt")
	for _, ft in ipairs({ "markdown", "yaml", "scss", "jsonc" }) do
		assert(formatters[ft][1] == "prettierd")
	end
	vim.cmd("FormatDisable!")
	assert(vim.b.disable_autoformat and not vim.g.disable_autoformat)
	vim.cmd("FormatEnable!")
	assert(not vim.b.disable_autoformat)
	local blink = require("blink.cmp.config")
	assert(blink.fuzzy.implementation == "prefer_rust_with_warning")
	assert(not blink.completion.ghost_text.enabled() and not vim.tbl_contains(blink.sources.default, "minuet"))
	print("PASS: LSP configuration, keymaps, formatters and completion")
end

local function check_parsers()
	local languages = {
		"bash",
		"c",
		"cpp",
		"css",
		"go",
		"html",
		"javascript",
		"json",
		"lua",
		"markdown",
		"markdown_inline",
		"python",
		"sql",
		"scss",
		"toml",
		"dockerfile",
		"make",
		"regex",
		"tsx",
		"typescript",
		"yaml",
	}
	assert(
		vim.wait(120000, function()
			for _, lang in ipairs(languages) do
				local ok, loaded = pcall(vim.treesitter.language.add, lang)
				if not ok or not loaded then
					return false
				end
			end
			return true
		end, 200),
		"Parser installation incomplete"
	)
	for _, ft in ipairs({
		"typescriptreact",
		"javascriptreact",
		"sh",
		"python",
		"c",
		"cpp",
		"sql",
		"yaml",
		"markdown",
		"lua",
		"scss",
		"toml",
		"dockerfile",
		"make",
	}) do
		vim.cmd.enew()
		vim.bo.filetype = ft
		assert(vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()], "No highlighting for " .. ft)
	end
	print("PASS: Tree-sitter")
end

local function check_snippets()
	local registry = require("blink.cmp.sources.snippets.default.registry").new({})
	assert(#registry:get_snippets_for_ft("lua") > 0, "Community snippets missing")
	local snippets = vim.json.decode(table.concat(vim.fn.readfile(root .. "/snippets/typescriptreact.json"), "\n"))
	local registered = registry:get_snippets_for_ft("typescriptreact")
	for _, snippet in pairs(snippets) do
		assert(
			vim.iter(registered):any(function(item)
				return item.prefix == snippet.prefix
			end),
			snippet.prefix
		)
		vim.cmd.enew({ bang = true })
		vim.api.nvim_buf_set_name(0, fixture .. "/test-button_" .. snippet.prefix .. ".tsx")
		local body = type(snippet.body) == "string" and snippet.body or table.concat(snippet.body, "\n")
		require("blink.cmp.config").snippets.expand(body)
		if snippet.prefix == "rfc" then
			local text = table.concat(vim.api.nvim_buf_get_lines(0, 0, -1, false), "\n")
			assert(
				text:find("TestButtonRfc: FC<Props>", 1, true) and text:find("export default TestButtonRfc;", 1, true),
				text
			)
		end
		vim.snippet.stop()
		vim.bo.modified = false
	end
	print("PASS: native snippets and TSX component name")
end

local function check_navigation()
	vim.fn.writefile({ '{"name":"nvim-smoke","lockfileVersion":3,"packages":{}}' }, fixture .. "/package-lock.json")
	vim.fn.writefile({ '{"compilerOptions":{"strict":true}}' }, fixture .. "/tsconfig.json")
	vim.fn.writefile(
		{
			'const value: number = "wrong";',
			"console.log(value);",
			"interface Button { a: string }",
			"interface Button { b: number }",
			"let button: Button;",
		},
		fixture .. "/test.ts"
	)
	vim.cmd.edit(fixture .. "/test.ts")
	assert(
		vim.wait(20000, function()
			return #vim.lsp.get_clients({ bufnr = 0, name = "vtsls" }) == 1 and #vim.diagnostic.get(0) > 0
		end),
		"vtsls did not attach and publish diagnostics"
	)
	assert(vim.fn.maparg(" co", "n", false, true).buffer == 1)
	vim.api.nvim_win_set_cursor(0, { 2, 13 })
	vim.fn.maparg("gd", "n", false, true).callback()
	assert(
		vim.wait(5000, function()
			return vim.fn.line(".") == 1 and vim.fn.col(".") == 7
		end),
		"gd did not jump"
	)
	assert(vim.fn.getqflist({ winid = 0 }).winid == 0)
	vim.api.nvim_win_set_cursor(0, { 5, 13 })
	vim.fn.maparg("gd", "n", false, true).callback()
	local picker
	assert(
		vim.wait(5000, function()
			picker = Snacks.picker.get({ source = "lsp_definitions" })[1]
			return picker and picker:count() == 2 and picker:current()
		end),
		"Missing searchable definition picker"
	)
	picker:action("confirm")
	assert(
		vim.wait(2000, function()
			return picker.closed and (vim.fn.line(".") == 3 or vim.fn.line(".") == 4)
		end),
		"Picker did not close and jump"
	)
	assert(vim.fn.getqflist({ winid = 0 }).winid == 0)
	io.stdout:write("PASS: vtsls diagnostics, direct jump and searchable multiple definitions\n")
end

local function check_tools()
	for ft, test in pairs({
		lua = { "local x={a=1,b=2}", "local x = { a = 1, b = 2 }" },
		typescript = { "const x={a:1,b:2}", "const x = { a: 1, b: 2 };" },
	}) do
		vim.cmd.enew()
		vim.bo.filetype = ft
		vim.api.nvim_buf_set_lines(0, 0, -1, false, { test[1] })
		local format_error
		require("conform").format({ async = false, timeout_ms = 5000 }, function(err)
			format_error = err
		end)
		assert(not format_error, tostring(format_error))
		assert(vim.api.nvim_get_current_line() == test[2], "Formatting failed for " .. ft)
		vim.bo.modified = false
	end
	local task = require("overseer").new_task({ cmd = { "printf", "NVIM_SMOKE_OK" } })
	task:start()
	assert(
		vim.wait(5000, function()
			return task:is_complete()
		end),
		"Task timed out"
	)
	assert(task.exit_code == 0)
	io.stdout:write("PASS: formatting and tasks\n")
end

local ok, err = xpcall(function()
	vim.env.LLAMA_API_KEY = nil
	vim.opt.rtp:prepend(root)
	vim.go.loadplugins = true
	dofile(root .. "/init.lua")
	require("lazy").load({ plugins = { "nvim-lspconfig", "overseer.nvim", "persistence.nvim", "conform.nvim" } })
	vim.fn.mkdir(fixture, "p")
	check_config()
	check_parsers()
	check_snippets()
	check_navigation()
	check_tools()
end, debug.traceback)
vim.fn.delete(fixture, "rf")
if not ok then
	io.stderr:write(err .. "\n")
	vim.cmd("cquit 1")
end
vim.cmd("qa!")
