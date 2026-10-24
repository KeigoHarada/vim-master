local function merge_dicts(mod_names)
  local result = {}
  for _, mod in ipairs(mod_names) do
    local ok, tbl = pcall(require, mod)
    if ok and type(tbl) == "table" then
      for k, v in pairs(tbl) do
        result[k] = v
      end
    end
  end
  return result
end

return {
  ui = require("vim-master.locales.ja.ui"),
  courses = require("vim-master.locales.ja.courses"),
  problems = merge_dicts({
    "vim-master.locales.ja.lv1_motion.p01_20",
    "vim-master.locales.ja.lv1_motion.p21_40",
    "vim-master.locales.ja.lv1_motion.p41_60",
    "vim-master.locales.ja.lv1_motion.p61_80",
    "vim-master.locales.ja.lv1_motion.p81_100",
    "vim-master.locales.ja.lv2_textobj.p01_20",
    "vim-master.locales.ja.lv2_textobj.p21_40",
    "vim-master.locales.ja.lv2_textobj.p41_60",
    "vim-master.locales.ja.lv2_textobj.p61_80",
    "vim-master.locales.ja.lv2_textobj.p81_100",
    "vim-master.locales.ja.lv3_multi.p01_20",
    "vim-master.locales.ja.lv3_multi.p21_40",
    "vim-master.locales.ja.lv3_multi.p41_60",
    "vim-master.locales.ja.lv3_multi.p61_80",
    "vim-master.locales.ja.lv3_multi.p81_100",
    "vim-master.locales.ja.practical_refactor",
    "vim-master.locales.ja.practical_log",
  }),
}
