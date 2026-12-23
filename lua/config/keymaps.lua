-- Remove Neovim's default gr* LSP mappings
for _, key in ipairs({
	"grn",
	"gra",
	"grx",
	"grr",
	"gri",
	"grt",
}) do
	pcall(vim.keymap.del, "n", key)
end

vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Windows
vim.keymap.set("n", "<leader>wv", "<cmd>vsplit<cr>", {
	desc = "Split vertically",
})

vim.keymap.set("n", "<leader>wh", "<cmd>split<cr>", {
	desc = "Split horizontally",
})

vim.keymap.set("n", "<leader>wd", "<cmd>close<cr>", {
	desc = "Close window",
})

vim.keymap.set("n", "<leader>wo", "<cmd>only<cr>", {
	desc = "Keep only this window",
})

vim.keymap.set("n", "<leader>w=", "<C-w>=", {
	desc = "Equalize windows",
})

vim.keymap.set("n", "<M-.>", "5<C-w>>", {
	desc = "Increase width",
})

vim.keymap.set("n", "<M-,>", "5<C-w><", {
	desc = "Decrease width",
})

vim.keymap.set("n", "<M-=>", "5<C-w>+", {
	desc = "Increase height",
})

vim.keymap.set("n", "<M-->", "5<C-w>-", {
	desc = "Decrease height",
})

-- Same actions with terminal-safe keys. Many terminals never send <M-*> with
-- punctuation, so <M-.> style keys are sugar, not the primary mapping.
vim.keymap.set("n", "<leader>w>", "5<C-w>>", {
	desc = "Increase width",
})

vim.keymap.set("n", "<leader>w<", "5<C-w><", {
	desc = "Decrease width",
})

vim.keymap.set("n", "<leader>w+", "5<C-w>+", {
	desc = "Increase height",
})

vim.keymap.set("n", "<leader>w-", "5<C-w>-", {
	desc = "Decrease height",
})

-- Window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move left" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move down" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move up" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move right" })

-- Buffers
vim.keymap.set("n", "<leader>bp", "<cmd>BufferLineTogglePin<cr>", { desc = "Toggle buffer pin" })
vim.keymap.set("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })

vim.keymap.set("n", "[b", "<cmd>BufferLineCyclePrev<cr>", {
	desc = "Previous buffer",
})

vim.keymap.set("n", "]b", "<cmd>BufferLineCycleNext<cr>", {
	desc = "Next buffer",
})

-- Diagnostics
vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, {
	desc = "Line diagnostics",
})

for key, count in pairs({ ["[e"] = -1, ["]e"] = 1 }) do
	vim.keymap.set("n", key, function()
		vim.diagnostic.jump({ count = count, severity = vim.diagnostic.severity.ERROR, float = true })
	end, { desc = count == 1 and "Next error" or "Previous error" })
end

vim.keymap.set("n", "<leader>ud", function()
	vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "Toggle diagnostics" })

local virtual_text
vim.keymap.set("n", "<leader>uv", function()
	local current = vim.diagnostic.config().virtual_text
	if current then
		virtual_text = current
	end
	vim.diagnostic.config({ virtual_text = not current and (virtual_text or true) })
end, { desc = "Toggle diagnostic virtual text" })

-- Other
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>", {
	desc = "Clear search highlight",
})
