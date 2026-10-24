local loader = require("vim-master.courses.loader")

return {
  id = "lv3_multi",
  problems = loader.merge_parts({
    "vim-master.courses.lv3_multi.p01_20",
    "vim-master.courses.lv3_multi.p21_40",
    "vim-master.courses.lv3_multi.p41_60",
    "vim-master.courses.lv3_multi.p61_80",
    "vim-master.courses.lv3_multi.p81_100",
  }),
}
