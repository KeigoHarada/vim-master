local config = require("vim-master.config")

local M = {}

-- ハイライトネームスペース
M.ns_id = vim.api.nvim_create_namespace("vim_master_menu")

-- 汎用: フローティングウィンドウの作成ヘルパー
function M.create_float(opts)
  local width = opts.width or math.floor(vim.o.columns * 0.6)
  local height = opts.height or math.floor(vim.o.lines * 0.5)
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  local buf = vim.api.nvim_create_buf(false, true)
  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"

  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = opts.border or (config.options.ui and config.options.ui.border) or "rounded",
    title = opts.title,
    title_pos = "center",
  })

  vim.wo[win].wrap = true
  vim.wo[win].breakindent = true

  return buf, win
end

-- 全角・半角混在テキストの自動折り返しヘルパー
function M.wrap_text(text, max_width, prefix)
  prefix = prefix or ""
  local lines = {}
  local raw_lines = vim.split(text or "", "\n", { plain = true })

  for _, raw_line in ipairs(raw_lines) do
    if vim.fn.strdisplaywidth(raw_line) <= max_width then
      table.insert(lines, prefix .. raw_line)
    else
      local cur_line = ""
      for char in raw_line:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
        if vim.fn.strdisplaywidth(cur_line .. char) > max_width then
          table.insert(lines, prefix .. cur_line)
          cur_line = char
        else
          cur_line = cur_line .. char
        end
      end
      if cur_line ~= "" then
        table.insert(lines, prefix .. cur_line)
      end
    end
  end

  return lines
end

return M
