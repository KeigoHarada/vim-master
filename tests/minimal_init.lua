local M = {}

-- runtimepathの設定
vim.cmd([[set runtimepath+=.,.deps/plenary.nvim]])
vim.o.swapfile = false
vim.o.shadafile = "NONE"

return M
