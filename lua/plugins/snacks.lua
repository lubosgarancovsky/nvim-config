local excluded = {
	".git",
	"node_modules",
	"dist",
	"build",
	".yarn",
	".vscode",
	".idea",
	".next",
	"coverage",
	".turbo",
	".cache",
	".nuxt",
	".output",
	".vercel",
	".parcel-cache",
	"__pycache__",
	".venv",
	".pytest_cache",
}

-- Explorer exceptions, not global search or LSP filters.
local included = {
	".zshrc",
	".env",
	".env.*",
	"*local*",
	".storybook",
	".nvmrc",
	".gitignore",
	".gitkeep",
	".pi",
	"AGENTS*",
	"CLAUDE*",
	"workspace",
	"private",
}

local header = [[
 ██████   █████                                ███
░░██████ ░░███                                ░░░
 ░███░███ ░███   ██████   ██████  █████ █████ ████  █████████████
 ░███░░███░███  ███░░███ ███░░███░░███ ░░███ ░░███ ░░███░░███░░███
 ░███ ░░██████ ░███████ ░███ ░███ ░███  ░███  ░███  ░███ ░███ ░███
 ░███  ░░█████ ░███░░░  ░███ ░███ ░░███ ███   ░███  ░███ ░███ ░███
 █████  ░░█████░░██████ ░░██████   ░░█████    █████ █████░███ █████
░░░░░    ░░░░░  ░░░░░░   ░░░░░░     ░░░░░    ░░░░░ ░░░░░ ░░░ ░░░░░
]]

-- Snacks centers each row separately. Restore the artwork's padding after trimming.
header = header:gsub("[^\n]+", function(row)
	return row .. string.rep(" ", 67 - vim.fn.strdisplaywidth(row))
end)

local function picker(key, source, desc, opts)
	return {
		"<leader>" .. key,
		function()
			Snacks.picker[source](opts)
		end,
		desc = desc,
	}
end

return {
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		opts = {
			animate = { enabled = true },
			bigfile = { enabled = true },
			bufdelete = { enabled = true },
			explorer = { enabled = true },
			gh = { enabled = true },
			git = { enabled = true },
			gitbrowse = { enabled = true },
			indent = { enabled = true },
			input = { enabled = true },
			lazygit = { enabled = true },
			notifier = { enabled = true },
			notify = { enabled = true },
			scroll = { enabled = true },
			statuscolumn = { enabled = true },
			terminal = { enabled = true },
			picker = {
				enabled = true,
				sources = {
					explorer = {
						layout = { layout = { position = "right", width = 45 } },
						exclude = excluded,
						include = included,
					},
					files = { hidden = true, ignored = false, exclude = excluded },
					grep = { exclude = excluded },
				},
			},
			dashboard = {
				enabled = true,
				sections = {
					{ section = "header" },
					{ section = "keys", gap = 1, padding = 1 },
				},
				preset = { header = header },
			},
		},
		keys = {
			picker("bb", "buffers", "Buffers"),
			picker("fb", "buffers", "Find buffers"),
			picker("ff", "files", "Find files"),
			picker("fF", "files", "Find files including ignored", { ignored = true }),
			picker("fz", "files", "Find Neovim config", { cwd = vim.fn.stdpath("config") }),
			picker("fg", "grep", "Find text"),
			picker("fh", "help", "Find help"),
			picker("fr", "recent", "Recent files"),
			picker("ft", "todo_comments", "Find TODOs"),
			picker("fp", "projects", "Find projects"),
			picker("fk", "keymaps", "Find keymaps"),
			picker("fc", "commands", "Find commands"),
			picker("fd", "diagnostics", "Find diagnostics"),
			picker("f.", "resume", "Resume picker"),
			picker("f/", "search_history", "Search history"),
			picker("f:", "command_history", "Command history"),
			picker("fu", "undo", "Undo history"),
			picker("fj", "jumps", "Jump list"),
			picker("fm", "marks", "Marks"),
			picker("fR", "registers", "Registers"),
			picker("fn", "notifications", "Notification history"),
			picker("sw", "grep_word", "Search word under cursor"),
			picker("ss", "lines", "Search current buffer"),
			picker("xx", "diagnostics", "Workspace diagnostics"),
			picker("xX", "diagnostics_buffer", "Buffer diagnostics"),
			picker("gi", "gh_issue", "GitHub issues (open)"),
			picker("gI", "gh_issue", "GitHub issues (all)", { state = "all" }),
			picker("gl", "git_log", "Git log"),
			picker("gL", "git_log_file", "File Git log"),
			picker("gf", "git_files", "Git files"),
			{
				"<leader>bd",
				function()
					Snacks.bufdelete()
				end,
				desc = "Delete buffer",
			},
			{
				"<leader>bD",
				function()
					Snacks.bufdelete({ force = true })
				end,
				desc = "Force delete buffer",
			},
			{
				"<leader>bo",
				function()
					Snacks.bufdelete.other()
				end,
				desc = "Delete other buffers",
			},
			{
				"<leader>e",
				function()
					Snacks.explorer()
				end,
				desc = "File explorer",
			},
			{
				"<leader>gg",
				function()
					Snacks.lazygit()
				end,
				desc = "LazyGit",
			},
			{
				"<leader>go",
				function()
					Snacks.gitbrowse.open()
				end,
				desc = "Open in Git host",
			},
			{
				"<leader>un",
				function()
					Snacks.notifier.hide()
				end,
				desc = "Dismiss notifications",
			},
			{
				"<C-/>",
				function()
					Snacks.terminal()
				end,
				mode = { "n", "t" },
				desc = "Terminal",
			},
		},
	},
}
