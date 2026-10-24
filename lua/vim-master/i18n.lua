local config = require("vim-master.config")

local M = {
  locales = {},
}

-- 現在の言語コードを取得
function M.get_lang()
  return (config.options and config.options.lang) or config.defaults.lang or "ja"
end

-- 指定された言語のロケール辞書（lua/vim-master/locales/<lang>/init.lua）を取得
local function get_locale_table(lang)
  if not M.locales[lang] then
    local ok, loaded = pcall(require, "vim-master.locales." .. lang)
    if ok and type(loaded) == "table" then
      M.locales[lang] = loaded
    end
  end
  if M.locales[lang] then
    return M.locales[lang]
  end
  -- フォールバック: ja
  if not M.locales["ja"] then
    M.locales["ja"] = require("vim-master.locales.ja")
  end
  return M.locales["ja"]
end

-- ロケールデータを動的に登録・マージする
function M.register_locale(lang, data)
  local base = M.locales[lang]
  if not base then
    local ok, loaded = pcall(require, "vim-master.locales." .. lang)
    base = (ok and type(loaded) == "table") and loaded or { ui = {}, courses = {}, problems = {} }
  end
  M.locales[lang] = vim.tbl_deep_extend("force", base, data or {})
end

-- UIメッセージの取得
function M.t(key)
  local lang = M.get_lang()
  local loc = get_locale_table(lang)
  if loc and loc.ui and loc.ui[key] then
    return loc.ui[key]
  end
  local fallback = get_locale_table("ja")
  return (fallback and fallback.ui and fallback.ui[key]) or key
end

-- コースおよび含まれる問題群のテキストを現在の言語辞書から解決
function M.localize_course(course)
  if not course then
    return nil
  end

  local lang = M.get_lang()
  local loc = get_locale_table(lang)
  local fb = get_locale_table("ja")

  local c_dict = (loc.courses and course.id and loc.courses[course.id])
    or (fb.courses and course.id and fb.courses[course.id])
    or {}

  local localized = vim.deepcopy(course)
  localized.name = c_dict.name or course.name or course.id or ""
  localized.description = c_dict.description or course.description or ""

  if localized.problems then
    for i, p in ipairs(localized.problems) do
      local p_dict = (loc.problems and p.id and loc.problems[p.id])
        or (fb.problems and p.id and fb.problems[p.id])
        or {}
      localized.problems[i].title = p_dict.title or p.title or p.id or ""
      localized.problems[i].mission = p_dict.mission or p.mission or ""
      localized.problems[i].explanation = p_dict.explanation or p.explanation or ""
    end
  end

  return localized
end

return M
