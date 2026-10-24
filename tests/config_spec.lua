local config = require("vim-master.config")

describe("vim-master.config", function()
  it("provides sensible default configuration", function()
    assert.is_not_nil(config.defaults)
    assert.are.equal("<CR>", config.defaults.keymaps.submit)
    assert.are.equal("<C-c>r", config.defaults.keymaps.reset)
    assert.are.equal("<C-c>q", config.defaults.keymaps.quit)
    assert.are.equal("rounded", config.defaults.ui.border)
    assert.is_not_nil(config.defaults.storage_path)
    assert.is_not_nil(config.defaults.custom_courses_dir)
  end)

  it("merges user options without losing defaults", function()
    config.setup({
      keymaps = {
        submit = "<Leader><CR>",
      },
      ui = {
        border = "single",
      },
    })

    assert.are.equal("<Leader><CR>", config.options.keymaps.submit)
    assert.are.equal("<C-c>r", config.options.keymaps.reset)
    assert.are.equal("<C-c>q", config.options.keymaps.quit)
    assert.are.equal("single", config.options.ui.border)
    assert.are.equal(0.5, config.options.ui.width_ratio)
  end)

  it("handles empty or nil setup arguments cleanly", function()
    config.setup()
    assert.are.equal("<CR>", config.options.keymaps.submit)

    config.setup({})
    assert.are.equal("<CR>", config.options.keymaps.submit)
  end)
end)
