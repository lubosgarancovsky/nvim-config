local llama = require("utils.llama")

local default_sources = {
	"lsp",
	"path",
	"snippets",
	"buffer",
}

local providers = {
	dadbod = {
		name = "Dadbod",
		module = "vim_dadbod_completion.blink",
	},
}

if llama.available and llama.model ~= nil then
	table.insert(default_sources, "minuet")

	providers.minuet = {
		name = "minuet",
		module = "minuet.blink",
		async = true,
		timeout_ms = 3000,
		score_offset = 50,
	}
end

return {
	{
		"saghen/blink.cmp",

		-- Pinned to a release tag, not `main`. Fact: the lockfile tracked branch
		-- main, and blink only downloads prebuilt Rust binaries when the plugin
		-- is on a release tag (or force_version is set).
		version = "1.*",

		dependencies = {
			"L3MON4D3/LuaSnip",
			"saghen/blink.lib",
		},

		opts = {
			snippets = {
				preset = "luasnip",
			},

			keymap = {
				preset = "super-tab",
			},

			completion = {
				ghost_text = {
					enabled = true,
				},
			},

			sources = {
				default = default_sources,
				providers = providers,
				per_filetype = {
					sql = { "dadbod", "snippets", "buffer", "path" },
					mysql = { "dadbod", "snippets", "buffer", "path" },
					plsql = { "dadbod", "snippets", "buffer", "path" },
				},
			},

			fuzzy = {
				-- Rust matcher: typo resistance, unicode, better sorting. Falls back
				-- to Lua with a warning if the prebuilt binary cannot be downloaded.
				implementation = "prefer_rust_with_warning",
			},
		},
	},

	{
		"L3MON4D3/LuaSnip",
		version = "v2.*",

		dependencies = {
			"rafamadriz/friendly-snippets",
		},

		opts = {},

		config = function(_, opts)
			require("luasnip").setup(opts)
			require("luasnip.loaders.from_vscode").lazy_load()
			require("snippets")
		end,
	},
}
