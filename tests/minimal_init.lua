local M = {}

-- runtimepathの設定
vim.cmd([[set runtimepath+=.,.deps/plenary.nvim]])
vim.o.swapfile = false

return M
