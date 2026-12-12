local map = vim.keymap.set

map("i", "<C-b>", "<ESC>^i", { desc = "move beginning of line" })
map("i", "<C-e>", "<End>", { desc = "move end of line" })
map("i", "<C-h>", "<Left>", { desc = "move left" })
map("i", "<C-l>", "<Right>", { desc = "move right" })
map("i", "<C-j>", "<Down>", { desc = "move down" })
map("i", "<C-k>", "<Up>", { desc = "move up" })

map("n", "n", "nzz")
map("n", "N", "Nzz")

vim.keymap.set("n", "<Esc>", function()
	-- clear "f" and "t" search of flash if active
	local ok, char = pcall(require, "flash.plugins.char")
	if ok and char.state then
		char.state:hide()
	end
	-- clear global highlights
	vim.cmd("noh")
	-- clear multicursors
	vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
end, { desc = "general clear highlights" })

map("n", "go", "f{a<CR><Esc>O", { desc = "Split and enter" })

-- Diagnostics
map("n", "<A-b>", function()
	-- no float to show tiny-inline-diagnostic
	vim.diagnostic.jump({ count = 1, float = false })
end)
map("n", "<A-S-b>", function()
	vim.diagnostic.jump({ count = -1, float = false })
end)

map("n", "<leader>o", function()
	local dir = vim.fn.expand("%:p:h")
	if dir ~= "" then
		vim.ui.open(dir)
	end
end, { desc = "Open folder" })

-- sqlmux
map("n", "<leader>sv", function()
	require("utils").open_cmd_win("sqlmux")
end, { desc = "Open sqlmux" })
