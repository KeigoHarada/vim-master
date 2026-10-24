local loader = require("vim-master.courses.loader")

return {
  id = "lv2_textobj",
  problems = loader.merge_parts({
    "vim-master.courses.lv2_textobj.p01_20",
    "vim-master.courses.lv2_textobj.p21_40",
    "vim-master.courses.lv2_textobj.p41_60",
    "vim-master.courses.lv2_textobj.p61_80",
    "vim-master.courses.lv2_textobj.p81_100",
  }),
}
