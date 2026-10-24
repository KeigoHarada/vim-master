local menu = require("vim-master.ui.menu")
local drill = require("vim-master.ui.drill")
local result = require("vim-master.ui.result")
local stats = require("vim-master.ui.stats")

local M = {
  show_menu = menu.show_menu,
  setup_drill_screen = drill.setup_drill_screen,
  render_problem = drill.render_problem,
  update_status = drill.update_status,
  notify_not_match = drill.notify_not_match,
  close_drill = drill.close_drill,
  show_result = result.show_result,
  show_stats = stats.show_stats,
}

return M
