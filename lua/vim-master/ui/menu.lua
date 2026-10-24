local storage = require("vim-master.storage")
local i18n = require("vim-master.i18n")
local util = require("vim-master.ui.util")
local stats_ui = require("vim-master.ui.stats")

local M = {}

function M.show_menu(courses, on_select)
  storage.load()

  local selected_idx = 1
  local width = 64
  local item_line_map = {}

  local function build_content(sel)
    local lines = {}
    local highlights = {}

    table.insert(lines, "")
    table.insert(lines, "   VimMaster")
    table.insert(highlights, { #lines - 1, "Title", 3, -1 })
    table.insert(lines, i18n.t("menu_subtitle"))
    table.insert(highlights, { #lines - 1, "Comment", 3, -1 })
    table.insert(lines, "  ──────────────────────────────────────────────────────────")
    table.insert(highlights, { #lines - 1, "Comment", 2, -1 })
    table.insert(lines, "")

    item_line_map = {}
    for i, c in ipairs(courses) do
      local is_selected = (i == sel)
      local prefix = is_selected and "▶  " or "   "
      local title_line = string.format(" %s%d. %s", prefix, i, c.name)
      table.insert(lines, title_line)
      item_line_map[i] = #lines - 1

      if is_selected then
        table.insert(highlights, { #lines - 1, "Directory", 1, -1 })
      else
        table.insert(highlights, { #lines - 1, "Normal", 1, -1 })
      end

      if c.description and c.description ~= "" then
        local desc_line = string.format("       %s", c.description)
        table.insert(lines, desc_line)
        table.insert(highlights, { #lines - 1, "Comment", 7, -1 })
      end
      table.insert(lines, "")
    end

    table.insert(lines, "  ──────────────────────────────────────────────────────────")
    table.insert(highlights, { #lines - 1, "Comment", 2, -1 })
    table.insert(lines, i18n.t("menu_footer"))
    table.insert(highlights, { #lines - 1, "SpecialKey", 3, -1 })
    table.insert(lines, "")

    return lines, highlights
  end

  local initial_lines = build_content(selected_idx)
  local height = math.min(#initial_lines, vim.o.lines - 4)

  local buf, win = util.create_float({
    width = width,
    height = height,
    title = i18n.t("menu_title"),
  })

  vim.wo[win].cursorline = false

  local function redraw()
    if not vim.api.nvim_buf_is_valid(buf) then
      return
    end
    vim.bo[buf].modifiable = true
    local lines, highlights = build_content(selected_idx)
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
    vim.bo[buf].modifiable = false

    vim.api.nvim_buf_clear_namespace(buf, util.ns_id, 0, -1)
    for _, hl in ipairs(highlights) do
      vim.api.nvim_buf_add_highlight(buf, util.ns_id, hl[2], hl[1], hl[3], hl[4])
    end

    local target_line = (item_line_map[selected_idx] or 4) + 1
    pcall(vim.api.nvim_win_set_cursor, win, { target_line, 1 })
  end

  redraw()

  local function close_menu()
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
  end

  vim.keymap.set("n", "j", function()
    if selected_idx < #courses then
      selected_idx = selected_idx + 1
      redraw()
    end
  end, { buffer = buf, nowait = true })

  vim.keymap.set("n", "k", function()
    if selected_idx > 1 then
      selected_idx = selected_idx - 1
      redraw()
    end
  end, { buffer = buf, nowait = true })

  for num = 1, math.min(#courses, 9) do
    vim.keymap.set("n", tostring(num), function()
      selected_idx = num
      redraw()
    end, { buffer = buf, nowait = true })
  end

  vim.keymap.set("n", "s", function()
    close_menu()
    stats_ui.show_stats()
  end, { buffer = buf, nowait = true })

  vim.keymap.set("n", "<CR>", function()
    close_menu()
    if courses[selected_idx] then
      on_select(courses[selected_idx])
    end
  end, { buffer = buf, nowait = true })

  vim.keymap.set("n", "q", close_menu, { buffer = buf, nowait = true })
  vim.keymap.set("n", "<Esc>", close_menu, { buffer = buf, nowait = true })
end

return M
