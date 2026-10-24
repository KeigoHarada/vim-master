local config = require("vim-master.config")
local engine = require("vim-master.engine")
local state = require("vim-master.state")
local storage = require("vim-master.storage")

describe("vim-master.engine", function()
  local test_dir = vim.fn.tempname()

  local dummy_course = {
    id = "dummy_course",
    name = "Dummy Course",
    problems = {
      {
        id = "dummy_p1",
        title = "Replace word",
        mission = "Change hello to world",
        filetype = "text",
        cursor = { 1, 0 },
        initial = "hello vim",
        target = "world vim",
        ideal_keys = "cwworld<Esc>",
        ideal_count = 8,
      },
    },
  }

  before_each(function()
    config.setup({
      storage_path = test_dir .. "/engine_stats.json",
    })
  end)

  it("starts course session and initializes windows and buffers", function()
    engine.start(dummy_course)

    assert.is_true(state.is_active)
    assert.are.equal("dummy_course", state.current_course.id)
    assert.are.equal("dummy_p1", state.current_problem.id)
    assert.is_not_nil(state.edit_buf)
    assert.is_not_nil(state.target_buf)
    assert.is_not_nil(state.edit_win)
    assert.is_not_nil(state.target_win)

    local edit_lines = vim.api.nvim_buf_get_lines(state.edit_buf, 0, -1, false)
    local target_lines = vim.api.nvim_buf_get_lines(state.target_buf, 0, -1, false)

    assert.are.equal("hello vim", table.concat(edit_lines, "\n"))
    assert.are.equal("world vim", table.concat(target_lines, "\n"))
  end)

  it("does not clear problem when submitted without matching target", function()
    engine.submit()

    assert.is_nil(state.result_win)

    storage.load()
    local rec = storage.data.problems["dummy_p1"]
    assert.is_true(rec == nil or rec.cleared_count == 0)
  end)

  it("clears problem when buffer matches target", function()
    vim.api.nvim_buf_set_lines(state.edit_buf, 0, -1, false, { "world vim" })
    state.keys_typed = { "c", "w", "w", "o", "r", "l", "d", "\27" }

    engine.submit()

    assert.is_not_nil(state.result_win)

    storage.load()
    local rec = storage.data.problems["dummy_p1"]
    assert.is_not_nil(rec)
    assert.are.equal(1, rec.cleared_count)
    assert.are.equal(8, rec.best_keys)
  end)

  it("stops course session cleanly", function()
    engine.stop()

    assert.is_false(state.is_active)
    assert.is_nil(state.key_hook)
  end)

  after_each(function()
    if state.is_active then
      engine.stop()
    end
    pcall(vim.fn.delete, test_dir, "rf")
  end)
end)
