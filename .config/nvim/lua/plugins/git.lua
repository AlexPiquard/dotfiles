return {
	-- git stuff
	"lewis6991/gitsigns.nvim",
	event = { "BufReadPost", "BufNewFile" },
	opts = {
		signs = {
			delete = { text = "󰍵" },
			changedelete = { text = "󱕖" },
		},
	},
	keys = {
		{ "<leader>hr", "<CMD>Gitsigns reset_hunk<CR>", desc = "Git reset hunk", mode = { "n", "v" } },
		{
			mode = "v",
			"<leader>hr",
			function()
				require("gitsigns").reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
			end,
			desc = "Git reset hunk",
		},
		{ "<leader>hR", "<CMD>Gitsigns reset_buffer<CR>", desc = "Git reset buffer" },
		{ "<leader>hp", "<CMD>Gitsigns preview_hunk<CR>", desc = "Git preview hunk" },
		{
			"<leader>hb",
			"<CMD>Gitsigns blame_line",
			desc = "Git blame",
		},
		{
			"<leader>lg",
			function()
				require("utils").open_cmd_win("lazygit")
			end,
			desc = "LazyGit",
		},
		{
			"<leader>gf",
			"<cmd>Pick git_commits path='%'<cr>",
			desc = "Git log [f]ile",
		},
		{
			"<leader>gl",
			"<cmd>Pick git_commits<cr>",
			desc = "Git [l]og",
		},
		{
			"<leader>gL",
			"<cmd>Pick git_log_line<cr>",
			desc = "Git log [L]ine",
		},
	},
}
