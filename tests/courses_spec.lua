local config = require("vim-master.config")
local loader = require("vim-master.courses.loader")

describe("vim-master.courses.loader", function()
  it("loads all builtin courses", function()
    local courses = loader.get_courses()
    assert.is_true(#courses >= 5)

    local ids = {}
    for _, c in ipairs(courses) do
      ids[c.id] = true
      assert.is_not_nil(c.id)
      assert.is_not_nil(c.name)
      assert.is_not_nil(c.problems)
      assert.is_true(#c.problems >= 1)

      for _, p in ipairs(c.problems) do
        assert.is_not_nil(p.id)
        assert.is_not_nil(p.title)
        assert.is_not_nil(p.mission)
        assert.is_not_nil(p.initial)
        assert.is_not_nil(p.target)
        assert.is_not_nil(p.ideal_count)
      end
    end

    assert.is_true(ids["lv1_motion"] == true)
    assert.is_true(ids["lv2_textobj"] == true)
    assert.is_true(ids["lv3_multi"] == true)
    assert.is_true(ids["practical_refactor"] == true)
    assert.is_true(ids["practical_log"] == true)
  end)

  it("retrieves a specific course by id", function()
    local c = loader.get_course("lv1_motion")
    assert.is_not_nil(c)
    assert.are.equal("lv1_motion", c.id)
    assert.are.equal(100, #c.problems)

    -- 存在しないIDの場合は先頭コースへフォールバック
    local fallback = loader.get_course("non_existent_course_xyz")
    assert.is_not_nil(fallback)
    assert.are.equal("lv1_motion", fallback.id)
  end)

  it("verifies all 100 problems in lv1_motion, lv2_textobj, and lv3_multi reach target via ideal_keys", function()
    local buf = vim.api.nvim_create_buf(false, true)
    vim.api.nvim_set_current_buf(buf)
    local win = vim.api.nvim_get_current_win()

    for _, course_id in ipairs({ "lv1_motion", "lv2_textobj", "lv3_multi" }) do
      local course = loader.get_course(course_id)
      assert.are.equal(100, #course.problems, "Expected 100 problems in " .. course_id)

      local seen_ids = {}
      for _, p in ipairs(course.problems) do
        assert.is_nil(seen_ids[p.id], "Duplicate problem id: " .. p.id)
        seen_ids[p.id] = true

        local key_len = #(p.ideal_keys:gsub("<Esc>", "X"):gsub("<CR>", "X"):gsub("<C%-.>", "X"))
        assert.are.equal(key_len, p.ideal_count, "ideal_count mismatch for " .. p.id)

        local init_lines = vim.split(p.initial, "\n", { plain = true })
        vim.api.nvim_buf_set_lines(buf, 0, -1, false, init_lines)
        vim.api.nvim_win_set_cursor(win, p.cursor or { 1, 0 })

        local keys = vim.api.nvim_replace_termcodes(p.ideal_keys, true, false, true)
        vim.api.nvim_feedkeys(keys, "ntx", false)

        local result_lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
        local result_text = table.concat(result_lines, "\n")
        assert.are.equal(p.target, result_text, "Simulation mismatch on " .. p.id)
      end
    end

    pcall(vim.api.nvim_buf_delete, buf, { force = true })
  end)

  it("picks a problem excluding the previous problem if possible", function()
    local course = loader.get_course("lv1_motion")
    if #course.problems > 1 then
      local first_id = course.problems[1].id
      for _ = 1, 5 do
        local picked = loader.pick_problem(course, first_id)
        assert.is_not_nil(picked)
        assert.are_not.equal(first_id, picked.id)
      end
    end
  end)

  it("loads custom courses from configured directory", function()
    local custom_tmp_dir = vim.fn.tempname()
    vim.fn.mkdir(custom_tmp_dir, "p")

    local custom_file = custom_tmp_dir .. "/custom_test.lua"
    local custom_content = [[
return {
  id = "custom_test",
  name = "My Custom Drill",
  description = "Custom testing course",
  problems = {
    {
      id = "c_01",
      title = "Custom Prob",
      mission = "Do custom stuff",
      initial = "foo",
      target = "bar",
      ideal_keys = "cwbar<Esc>",
      ideal_count = 6,
    }
  }
}
]]
    local f = io.open(custom_file, "w")
    f:write(custom_content)
    f:close()

    config.setup({
      custom_courses_dir = custom_tmp_dir,
    })

    local courses = loader.get_courses()
    local found = false
    for _, c in ipairs(courses) do
      if c.id == "custom_test" then
        found = true
        assert.is_true(c.is_custom)
        assert.are.equal("My Custom Drill", c.name)
        assert.are.equal(1, #c.problems)
        break
      end
    end
    assert.is_true(found)

    pcall(vim.fn.delete, custom_tmp_dir, "rf")
  end)
end)
