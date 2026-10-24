local config = require("vim-master.config")
local i18n = require("vim-master.i18n")
local loader = require("vim-master.courses.loader")

describe("vim-master.i18n", function()
  before_each(function()
    config.setup({ lang = "ja" })
  end)

  it("loads default ja locale from separated locale files", function()
    assert.are.equal("ja", i18n.get_lang())
    assert.are.equal("   CLEAR!", i18n.t("result_clear"))
    assert.are.equal("[未クリア]", i18n.t("stats_uncleared"))

    local c = loader.get_course("lv1_motion")
    assert.are.equal("Lv.1: 行内移動・瞬発力", c.name)
    assert.are.equal("第2引数の削除", c.problems[1].title)
  end)

  it("resolves UI, course, and problem texts from another registered locale with ja fallback", function()
    i18n.register_locale("en", {
      ui = {
        stats_uncleared = "[Uncleared]",
      },
      courses = {
        lv1_motion = {
          name = "Lv.1: Intra-line Motion",
          description = "Fast horizontal navigation",
        },
      },
      problems = {
        lv1_01 = {
          title = "Delete 2nd Argument",
          mission = "Remove `, debug=True`",
          explanation = "Jump with f, and delete until ) with dt).",
        },
      },
    })

    config.setup({ lang = "en" })
    assert.are.equal("[Uncleared]", i18n.t("stats_uncleared"))
    -- 未翻訳のUIキーは ja にフォールバックする
    assert.are.equal("   CLEAR!", i18n.t("result_clear"))

    local c = loader.get_course("lv1_motion")
    assert.are.equal("Lv.1: Intra-line Motion", c.name)
    assert.are.equal("Fast horizontal navigation", c.description)
    assert.are.equal("Delete 2nd Argument", c.problems[1].title)
    assert.are.equal("Remove `, debug=True`", c.problems[1].mission)
    assert.are.equal("Jump with f, and delete until ) with dt).", c.problems[1].explanation)
    -- 未翻訳の問題（lv1_02）は ja にフォールバックする
    assert.are.equal("クォート内の書き換え", c.problems[2].title)
  end)
end)
