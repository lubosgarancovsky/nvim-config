local llama = require("utils.llama")

return {
	{
		"milanglacier/minuet-ai.nvim",
		lazy = true,
		init = function()
			llama.discover(function(model)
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
							model = model,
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
				-- FileType may have fired before discovery completed.
				local ignore = require("minuet").config.virtualtext.auto_trigger_ignore_ft
				for _, buf in ipairs(vim.api.nvim_list_bufs()) do
					if
						vim.api.nvim_buf_is_loaded(buf)
						and vim.bo[buf].buftype == ""
						and not vim.tbl_contains(ignore, vim.bo[buf].filetype)
					then
						vim.b[buf].minuet_virtual_text_auto_trigger = true
					end
				end
			end)
		end,
	},
}
