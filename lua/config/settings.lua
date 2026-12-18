local M = {
	ui = {
		transparent = false,
		header = [[
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣀⣀⣀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⣀⡤⠖⠛⠋⠉⠉⠀⠉⠁⠲⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⣠⡾⠋⠀⠀⠀⠀⠀⠀⠀⠀⣀⣼⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⢀⣶⠋⠀⠀⠀⠀⢀⣠⡤⠖⠒⠛⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⣾⠁⠀⠀⠀⢀⣴⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⡴⠶⣦⠀⠀⠀⠀⠀⠀⠀
⢸⣧⠀⠀⠀⢀⡿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣴⠞⠁⠀⠀⣿⠀⠀⢀⣶⣦⠀⠀
⢸⡀⠀⠀⠀⢸⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢴⠟⠁⠀⠀⠀⠀⠿⠶⢴⣟⡀⢹⡆⠀
⠘⣷⠀⠀⠀⠈⢷⡄⣀⡤⠶⠚⠋⠉⠉⠉⠉⠉⠙⠓⠶⣿⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⢶⣷⠀
⠀⠘⢷⡀⠀⠀⠀⠙⢿⣆⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⢷⣄⠀⣀⣀⠀⠀⠀⠀⠀⠀⠀⢻⡀
⠀⠀⠈⢻⣦⡀⠀⠀⠀⠀⠉⠛⢦⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⣷⡍⠉⠹⣶⠀⠀⠀⢀⣶⣾⡇
⠀⠀⢠⡞⠈⠛⠶⢤⣀⣀⠀⠀⠀⠈⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢷⠀⠀⠀⣴⣶⣦⠙⠀⢠⡗
⠀⢀⡟⠀⠀⠀⠀⠀⠀⠈⣀⠀⡄⢀⡈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠸⣧⠀⠷⠼⢿⣏⣄⢀⣼⠇
⠀⢸⣧⠀⠀⠀⠀⠀⠀⠀⢠⠿⣿⡁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠀⠀⠀⢀⣉⣽⠟⠃⠀
⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠃⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠰⡞⢻⡯⠉⠀⠀⠀⠀
⠀⢸⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣴⡀⠀⠀⠀⣿⠀⠀⠀⠀⠀⠀⠀
⠀⠈⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠀⠀⣶⠀⢸⠀⠀⠀⠀⠀⠀⠀
⠀⠀⢹⡆⠀⠀⠀⠀⢀⠀⠀⠀⠀⠀⠀⠀⢠⠇⠀⠀⠀⠀⠀⢠⡟⢁⣾⠃⠀⢸⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⢻⡀⠀⠀⠀⠙⠷⣤⣀⠀⠀⠀⠀⣸⡀⠀⠀⠀⠀⠀⣸⣷⠟⡇⠀⠀⠛⢷⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⣷⡀⠀⠀⠀⠀⠸⡏⠉⠉⠉⠉⢻⠃⠀⠀⠀⠀⢠⡏⠁⠀⠻⣦⣤⣤⠾⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⣸⠷⠀⠀⠀⠀⠀⣿⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠺⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢿⣁⠀⠀⠀⠀⢀⣿⠀⠀⠀⠀⠘⣧⡀⠀⣀⣀⣠⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠉⠉⠉⠙⠛⠋⠁⠀⠀⠀⠀⠀⠈⠉⠉⠉⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
]],
	},
	ai = {
		enabled = false,
		completion_model = "",
		chat_model = "",
	},
	db = {
		connections = {},
	},
}

local function merge(defaults, overrides)
	local result = vim.deepcopy(defaults)

	for key, value in pairs(overrides or {}) do
		if type(value) == "table" and type(result[key]) == "table" then
			result[key] = merge(result[key], value)
		else
			result[key] = value
		end
	end

	return result
end

-- Report configuration problems where they can be seen. Errors raised inside
-- plugin config functions are caught by lazy.nvim and easy to miss.
local function complain(msg)
	vim.emsg("nvim config: " .. msg)
end

local loaded = nil

function M.load()
	-- Memoize: every plugin file that needs this table calls load() at startup.
	if loaded then
		return loaded
	end

	local path = vim.fn.stdpath("config") .. "/lua/config/local.lua"
	local ok, local_config = pcall(require, "config.local")

	if not ok then
		-- Missing file is normal. A broken file is not: loading it must not fail
		-- quietly, otherwise a typo in the Git-ignored layer changes nothing.
		if vim.uv.fs_stat(path) ~= nil then
			complain("failed to load config/local.lua: " .. tostring(local_config))
		end

		loaded = vim.deepcopy(M)
		return loaded
	end

	if type(local_config) ~= "table" then
		complain("config/local.lua must return a table, defaults are used")

		loaded = vim.deepcopy(M)
		return loaded
	end

	loaded = merge(M, local_config)

	if loaded.ai.enabled and (loaded.ai.completion_model == "" or loaded.ai.chat_model == "") then
		complain("ai is enabled but a model id is empty")
	end

	return loaded
end

return M
