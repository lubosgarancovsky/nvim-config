-- Will not be displayed in picker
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
}

-- Will be displayed in picker even if gitignored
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

return {
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		opts = {
			animate = {
				enabled = true,
			},
			bigfile = {
				enabled = true,
			},
			bufdelete = {
				enabled = true,
			},
			explorer = {
				enabled = true,
			},
			gh = {
				enabled = true,
			},
			git = {
				enabled = true,
			},
			gitbrowse = {
				enabled = true,
			},
			indent = {
				enabled = true,
			},
			input = {
				enabled = true,
			},
			lazygit = {
				enabled = true,
			},
			notifier = {
				enabled = true,
			},
			notify = {
				enabled = true,
			},
			picker = {
				enabled = true,
				sources = {
					explorer = {
						layout = {
							layout = {
								position = "right",
								width = 45,
							},
						},
						exclude = excluded,
						include = included,
					},
					files = {
						hidden = true,
						ignored = true,
						exclude = excluded,
					},

					grep = {
						exclude = excluded,
					},
				},
			},
			scroll = {
				enabled = true,
			},
			statuscolumn = {
				enabled = true,
			},
			terminal = {
				enabled = true,
			},

			dashboard = {
				enabled = true,
				sections = {
					{ section = "header" },
					{ section = "keys", gap = 1, padding = 1 },
				},
				preset = {
					header = header,
				},
			},
		},
		keys = {
			{
				"<leader>bb",
				function()
					Snacks.picker.buffers()
				end,
				desc = "Buffers",
			},

			{
				"<leader>bd",
				function()
					Snacks.bufdelete()
				end,
				desc = "Delete Buffer",
			},

			{
				"<leader>bo",
				function()
					Snacks.bufdelete.other()
				end,
				desc = "Delete Other Buffers",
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

			-- Git
			{
				"<leader>gi",
				function()
					Snacks.picker.gh_issue()
				end,
				desc = "GitHub Issues (open)",
			},
			{
				"<leader>gI",
				function()
					Snacks.picker.gh_issue({ state = "all" })
				end,
				desc = "GitHub Issues (all)",
			},
			{
				"<leader>go",
				function()
					Snacks.gitbrowse.open()
				end,
				desc = "Open Repository",
			},

			-- Picker
			{
				"<leader>ff",
				function()
					Snacks.picker.files()
				end,
				desc = "Find Files",
			},
			{
				"<leader>fg",
				function()
					Snacks.picker.grep()
				end,
				desc = "Find Text",
			},
			{
				"<leader>fb",
				function()
					Snacks.picker.buffers()
				end,
				desc = "Find Buffers",
			},
			{
				"<leader>fh",
				function()
					Snacks.picker.help()
				end,
				desc = "Find Help",
			},
			{
				"<leader>fr",
				function()
					Snacks.picker.recent()
				end,
				desc = "Find Recent",
			},
			{
				"<leader>ft",
				function()
					Snacks.picker.todo_comments()
				end,
				desc = "Find TODOs",
			},
			{
				"<leader>fp",
				function()
					Snacks.picker.projects()
				end,
				desc = "Find Projects",
			},
			{
				"<leader>fk",
				function()
					Snacks.picker.pick({ source = "keymaps" })
				end,
				desc = "Find Keymaps",
			},
			{
				"<leader>fc",
				function()
					Snacks.picker.pick({ source = "commands" })
				end,
				desc = "Find Commands",
			},
			{
				"<leader>fd",
				function()
					Snacks.picker.diagnostics()
				end,
				desc = "Find Diagnostics",
			},
			{
				"<leader>sw",
				function()
					Snacks.picker.grep_word()
				end,
				desc = "Search word under cursor",
			},
			{
				"<leader>ss",
				function()
					Snacks.picker.lines()
				end,
				desc = "Search current buffer",
			},

			-- Terminal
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
