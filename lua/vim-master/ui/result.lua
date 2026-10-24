local state = require("vim-master.state")
local i18n = require("vim-master.i18n")
local util = require("vim-master.ui.util")

local M = {}

function M.show_result(problem, stats, callbacks)
  local lines = {}
  local highlights = {}

  table.insert(lines, "")
  table.insert(lines, "   VimMaster")
  table.insert(highlights, { #lines - 1, "Title", 3, -1 })

  table.insert(lines, i18n.t("result_clear"))
  table.insert(highlights, { #lines - 1, "DiagnosticOk", 3, -1 })

  table.insert(lines, "  ──────────────────────────────────────────────────────────")
  table.insert(highlights, { #lines - 1, "Comment", 2, -1 })
  table.insert(lines, "")

  local score_str = string.format(
    "   Keys: %-3d (Par: %-2d)               Time: %.2fs",
    stats.keys_count,
    stats.ideal_count,
    stats.time_sec
  )
  table.insert(lines, score_str)
  table.insert(highlights, { #lines - 1, "Special", 3, -1 })
  table.insert(lines, "")

  table.insert(lines, "  ──────────────────────────────────────────────────────────")
  table.insert(highlights, { #lines - 1, "Comment", 2, -1 })

  local max_key_len = 40
  local yk_str = stats.your_keys_str or ""
  if #yk_str > max_key_len then
    yk_str = string.sub(yk_str, 1, max_key_len - 6) .. string.format("... (%d keys)", stats.keys_count)
  end

  local ik_str = problem.ideal_keys or "N/A"
  if #ik_str > max_key_len then
    ik_str = string.sub(ik_str, 1, max_key_len - 3) .. "..."
  end

  local yk_line = string.format("   Your Keys  : %s", yk_str)
  table.insert(lines, yk_line)
  table.insert(highlights, { #lines - 1, "Keyword", 3, 15 })

  local ik_line = string.format("   Ideal Keys : %s", ik_str)
  table.insert(lines, ik_line)
  table.insert(highlights, { #lines - 1, "DiagnosticOk", 3, 15 })
  table.insert(highlights, { #lines - 1, "Function", 16, -1 })

  table.insert(lines, "  ──────────────────────────────────────────────────────────")
  table.insert(highlights, { #lines - 1, "Comment", 2, -1 })
  table.insert(lines, "")

  table.insert(lines, i18n.t("result_explanation_header"))
  table.insert(highlights, { #lines - 1, "Title", 3, -1 })

  local exp_text = (problem.explanation and problem.explanation ~= "")
    and problem.explanation
    or i18n.t("result_no_explanation")
  local exp_lines = util.wrap_text(exp_text, 56, "   ")
  for _, el in ipairs(exp_lines) do
    table.insert(lines, el)
    table.insert(highlights, { #lines - 1, "Normal", 3, -1 })
  end
  table.insert(lines, "")

  table.insert(lines, "  ──────────────────────────────────────────────────────────")
  table.insert(highlights, { #lines - 1, "Comment", 2, -1 })
  table.insert(lines, i18n.t("result_footer"))
  table.insert(highlights, { #lines - 1, "SpecialKey", 3, -1 })
  table.insert(lines, "")

  local width = math.min(68, vim.o.columns - 4)
  local height = math.min(#lines + 1, vim.o.lines - 4)
  local buf, win = util.create_float({
    width = width,
    height = height,
    title = i18n.t("result_title"),
  })

  state.result_buf = buf
  state.result_win = win

  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false

  vim.api.nvim_buf_clear_namespace(buf, util.ns_id, 0, -1)
  for _, hl in ipairs(highlights) do
    vim.api.nvim_buf_add_highlight(buf, util.ns_id, hl[2], hl[1], hl[3], hl[4])
  end

  local function close_result()
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
    state.result_buf = nil
    state.result_win = nil
  end

  vim.keymap.set("n", "r", function()
    close_result()
    callbacks.on_retry()
  end, { buffer = buf, nowait = true })

  local function go_next()
    close_result()
    callbacks.on_next()
  end
  vim.keymap.set("n", "<CR>", go_next, { buffer = buf, nowait = true })
  vim.keymap.set("n", "n", go_next, { buffer = buf, nowait = true })

  vim.keymap.set("n", "q", function()
    close_result()
    callbacks.on_quit()
  end, { buffer = buf, nowait = true })
end

return M
