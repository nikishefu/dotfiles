vim.g.mapleader = " "
vim.keymap.set("v", "<leader>y", "\"+y")
vim.keymap.set("i", "<C-c>", "<Esc>")
vim.keymap.set("n", "<CR>", vim.lsp.buf.definition)
vim.keymap.set("n", "<leader>dv", vim.diagnostic.open_float, { desc = "Show diagnostics" })
