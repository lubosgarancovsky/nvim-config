-- Native snippets do not support regex transforms of TM_FILENAME_BASE.
local function expand(snippet)
	if snippet:find("$NVIM_COMPONENT", 1, true) then
		local parts = vim.split(vim.fn.expand("%:t:r"), "[-_%s]+", { trimempty = true })
		for i, part in ipairs(parts) do
			parts[i] = part:sub(1, 1):upper() .. part:sub(2)
		end
		local name = vim.fn.escape(table.concat(parts), "\\$}")
		snippet = snippet:gsub("%$NVIM_COMPONENT", function()
			return name
		end)
	end
	vim.snippet.expand(snippet)
end

return {
	{
		"saghen/blink.cmp",
		version = "1.*",
		dependencies = { "rafamadriz/friendly-snippets" },
		opts = {
			snippets = { expand = expand },
			keymap = { preset = "super-tab" },
			completion = { ghost_text = { enabled = false } },
			sources = {
				default = { "lazydev", "lsp", "path", "snippets", "buffer" },
				providers = {
					lazydev = {
						name = "LazyDev",
						module = "lazydev.integrations.blink",
						score_offset = 100,
						enabled = function()
							return vim.bo.filetype == "lua"
						end,
					},
				},
			},
			fuzzy = { implementation = "prefer_rust_with_warning" },
		},
	},
}
