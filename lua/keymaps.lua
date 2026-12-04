-- Disable nvim 0.11 default LSP keymaps (we define our own)
for _, m in ipairs({
	{ "n", "grr" },
	{ "n", "gri" },
	{ "n", "grn" },
	{ "n", "grt" },
	{ "n", "gra" },
	{ "x", "gra" },
	{ "n", "gO" },
}) do
	pcall(vim.keymap.del, m[1], m[2])
end

vim.keymap.set("n", "<Esc>", "<cmd> noh <CR>", { desc = "Clear highlights" })
vim.keymap.set("n", ";", ":", { nowait = true, desc = "Enter Command Mode" })
vim.keymap.set("n", "<C-s>", "<cmd> w <CR>", { desc = "Save file" })
vim.keymap.set("n", "<C-c>", "<cmd> %y+ <CR>", { desc = "Copy whole file" })
vim.keymap.set(
	"n",
	"<leader>fy",
	require("config.utils").copy_file_path_and_line_number,
	{ desc = "Copy File Path and Line Number" }
)

vim.keymap.set("n", "<C-d>", "<C-d>zz", { nowait = true, desc = "Page Down and Center" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { nowait = true, desc = "Page Up and Center" })
vim.keymap.set("i", "<C-b>", "<ESC>^i", { desc = "Beginning of line" })
vim.keymap.set("i", "<C-e>", "<End>", { desc = "End of line" })

local rex = vim.env.REX_BIN_DIR and vim.fs.joinpath(vim.env.REX_BIN_DIR, "rex") or "rex"

local function navigate(wincmd, direction)
	return function()
		local win = vim.api.nvim_get_current_win()
		vim.cmd.wincmd(wincmd)
		if vim.api.nvim_get_current_win() == win then
			vim.system({ rex, "focus", direction, "--wrap" })
		end
	end
end

vim.keymap.set("n", "<C-h>", navigate("h", "left"), { desc = "Window left" })
vim.keymap.set("n", "<C-l>", navigate("l", "right"), { desc = "Window right" })
vim.keymap.set("n", "<C-j>", navigate("j", "down"), { desc = "Window down" })
vim.keymap.set("n", "<C-k>", navigate("k", "up"), { desc = "Window Up" })
vim.keymap.set("n", "<M-S-Up>", "<cmd>resize +2<cr>", { desc = "Increase window height" })
vim.keymap.set("n", "<M-S-Down>", "<cmd>resize -2<cr>", { desc = "Decrease window height" })
vim.keymap.set("n", "<M-S-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease window width" })
vim.keymap.set("n", "<M-S-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase window width" })
vim.keymap.set("n", "<leader>-", "<cmd>split<CR>", { desc = "Split window horizontally" })
vim.keymap.set("n", "<leader>|", "<cmd>vsplit<CR>", { desc = "Split window vertically" })

vim.keymap.set("v", "<", "<gv", { desc = "Indent line" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent line" })
vim.keymap.set("x", "p", 'p:let @+=@0<CR>:let @"=@0<CR>', { desc = "Dont copy replaced text", silent = true })

vim.keymap.set("n", "<M-j>", "<cmd>cnext<CR>zz", { desc = "Next quickfix" })
vim.keymap.set("n", "<M-k>", "<cmd>cprev<CR>zz", { desc = "Previous quickfix" })
vim.keymap.set("n", "<leader>qq", "<cmd>qa<CR>", { desc = "Quit All" })
