local M = {
	server = "http://192.168.1.3:9931",
	default_model = "mellum-4b-base.Q8_0",
}

-- Do not block startup or activate Minuet when the server is offline.
function M.discover(ready)
	local key = vim.env.LLAMA_API_KEY
	if not key or key == "" or vim.fn.executable("curl") == 0 then
		return
	end
	vim.system(
		{
			"curl",
			"--silent",
			"--fail",
			"--connect-timeout",
			"1",
			"--max-time",
			"3",
			"--header",
			"Authorization: Bearer " .. key,
			M.server .. "/v1/models",
		},
		{ text = true },
		vim.schedule_wrap(function(result)
			if result.code ~= 0 then
				return
			end
			local ok, response = pcall(vim.json.decode, result.stdout)
			if not ok or type(response) ~= "table" or type(response.data) ~= "table" then
				return
			end
			local fallback
			for _, model in ipairs(response.data) do
				if type(model) == "table" and type(model.id) == "string" and model.id ~= "" then
					if model.id == M.default_model then
						return ready(model.id)
					end
					fallback = fallback or model.id
				end
			end
			if fallback then
				ready(fallback)
			end
		end)
	)
end

return M
