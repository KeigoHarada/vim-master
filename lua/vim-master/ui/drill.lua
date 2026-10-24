local config = require("vim-master.config")
local state = require("vim-master.state")
local i18n = require("vim-master.i18n")

local M = {}

function M.setup_drill_screen(on_submit, on_reset, on_quit)
  state.prev_tab = vim.api.nvim_get_current_tabpage()
  vim.cmd("tabnew")
  state.tabpage = vim.api.nvim_get_current_tabpage()

  -- 左: 編集用バッファ
  state.edit_buf = vim.api.nvim_create_buf(false, true)
  vim.bo[state.edit_buf].buftype = "nofile"
  vim.bo[state.edit_buf].bufhidden = "wipe"
  vim.bo[state.edit_buf].swapfile = false
  state.edit_win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_buf(state.edit_win, state.edit_buf)
  pcall(vim.api.nvim_buf_set_name, state.edit_buf, "[EDIT]")

  -- 右: 目標テキスト用バッファ (左右スプリット)
  vim.cmd("rightbelow vsplit")
  state.target_buf = vim.api.nvim_create_buf(false, true)
  vim.bo[state.target_buf].buftype = "nofile"
  vim.bo[state.target_buf].bufhidden = "wipe"
  vim.bo[state.target_buf].swapfile = false
  state.target_win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_buf(state.target_win, state.target_buf)
  pcall(vim.api.nvim_buf_set_name, state.target_buf, "[TARGET]")

  -- 連動スクロールと行番号の設定
  for _, win in ipairs({ state.edit_win, state.target_win }) do
    vim.wo[win].number = true
    vim.wo[win].scrollbind = true
    vim.wo[win].wrap = false
  end

  vim.api.nvim_set_current_win(state.edit_win)

  local keymaps = config.options.keymaps or config.defaults.keymaps

  if keymaps.submit and keymaps.submit ~= "" then
    vim.keymap.set("n", keymaps.submit, on_submit, {
      buffer = state.edit_buf,
      nowait = true,
      desc = "VimMaster: Submit answer",
    })
  end

  if keymaps.reset and keymaps.reset ~= "" then
    vim.keymap.set("n", keymaps.reset, on_reset, {
      buffer = state.edit_buf,
      nowait = true,
      desc = "VimMaster: Reset problem",
    })
  end

  if keymaps.quit and keymaps.quit ~= "" then
    vim.keymap.set("n", keymaps.quit, on_quit, {
      buffer = state.edit_buf,
      nowait = true,
      desc = "VimMaster: Quit drill",
    })
  end
end

function M.render_problem(problem)
  state.current_problem = problem

  vim.bo[state.edit_buf].modifiable = true
  local init_lines = vim.split(problem.initial or "", "\n", { plain = true })
  vim.api.nvim_buf_set_lines(state.edit_buf, 0, -1, false, init_lines)

  vim.bo[state.target_buf].modifiable = true
  local target_lines = vim.split(problem.target or "", "\n", { plain = true })
  vim.api.nvim_buf_set_lines(state.target_buf, 0, -1, false, target_lines)
  vim.bo[state.target_buf].modifiable = false

  if problem.filetype then
    vim.bo[state.edit_buf].filetype = problem.filetype
    vim.bo[state.target_buf].filetype = problem.filetype
  end

  local cursor = problem.cursor or { 1, 0 }
  pcall(vim.api.nvim_win_set_cursor, state.edit_win, { cursor[1], cursor[2] })
end

function M.update_status(keys_count)
  local keymaps = config.options.keymaps or config.defaults.keymaps
  local msg = string.format(
    " [Keys: %d]  %s: Submit  %s: Reset  %s: Quit",
    keys_count,
    keymaps.submit == "\r" and "<Enter>" or keymaps.submit,
    keymaps.reset,
    keymaps.quit
  )
  vim.api.nvim_echo({ { msg, "Normal" } }, false, {})
end

function M.notify_not_match()
  vim.api.nvim_echo({ { i18n.t("not_match"), "WarningMsg" } }, false, {})
end

function M.close_drill()
  if state.tabpage and vim.api.nvim_tabpage_is_valid(state.tabpage) then
    vim.cmd("tabclose")
  end
  state.clear()
end

return M
