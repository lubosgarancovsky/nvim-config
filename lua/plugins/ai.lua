local llama = require("utils.llama")

return {
	{
		"milanglacier/minuet-ai.nvim",
		cond = llama.available and llama.model ~= nil,
		config = function()
			require("minuet").setup({
				provider = "openai_fim_compatible",
				n_completions = 1,
				context_window = 8192,
				context_ratio = 0.75,
				request_timeout = 10,
				throttle = 500,
				debounce = 250,
				provider_options = {
					openai_fim_compatible = {
						api_key = "LLAMA_API_KEY",
						name = "Llama.cpp",
						end_point = llama.server .. "/v1/completions",
						model = llama.model,
						optional = {
							max_tokens = 128,
							temperature = 0.1,
							top_p = 0.95,
							top_k = 40,
							repeat_penalty = 1.0,
							stop = {
								"<fim_prefix>",
								"<fim_suffix>",
								"<fim_middle>",
								"<fim_pad>",
								"<filename>",
								"<reponame>",
								"</s>",
							},
						},
						template = {
							prompt = function(before, after, _)
								local filename = vim.fn.expand("%:t")

								return "<filename>"
									.. filename
									.. "\n"
									.. "<fim_suffix>"
									.. after
									.. "<fim_prefix>"
									.. before
									.. "<fim_middle>"
							end,
							suffix = false,
						},
					},
				},
				virtualtext = {
					auto_trigger_ft = { "*" },
					hl_group = "Comment",
					keymap = {
						accept = "<A-A>",
						accept_line = "<A-a>",
						accept_n_lines = "<A-z>",
						next = "<A-]>",
						prev = "<A-[>",
						dismiss = "<A-e>",
					},
				},
			})
		end,
	},
}
