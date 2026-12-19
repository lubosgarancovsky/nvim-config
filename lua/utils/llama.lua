local M = {}

M.server = "http://192.168.1.3:9931"
M.default_model = "mellum-4b-base.Q8_0"
M.available = false
M.model = nil
M.error = nil

function M.refresh()
	M.available = false
	M.model = nil
	M.error = nil

	local api_key = vim.env.LLAMA_API_KEY

	if not api_key or api_key == "" then
		M.error = "API key missing"
		return
	end

	local result = vim.system({
		"curl",
		"--silent",
		"--show-error",
		"--fail",
		"--connect-timeout",
		"1",
		"--max-time",
		"3",
		"--header",
		"Authorization: Bearer " .. api_key,
		M.server .. "/v1/models",
	}, { text = true }):wait()

	if result.code ~= 0 then
		M.error = result.stderr
		return
	end

	local ok, response = pcall(vim.json.decode, result.stdout)

	if not ok then
		M.error = "Invalid JSON response"
		return
	end

	if type(response) ~= "table" or type(response.data) ~= "table" then
		M.error = "Invalid model response"
		return
	end

	M.available = true

	for _, model in ipairs(response.data) do
		if model.id == M.default_model then
			M.model = model.id
			return
		end
	end

	if response.data[1] then
		M.model = response.data[1].id
	else
		M.error = "No models available"
	end
end

M.refresh()

return M
