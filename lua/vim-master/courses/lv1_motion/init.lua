local loader = require("vim-master.courses.loader")

return {
  id = "lv1_motion",
  problems = loader.merge_parts({
    "vim-master.courses.lv1_motion.p01_20",
    "vim-master.courses.lv1_motion.p21_40",
    "vim-master.courses.lv1_motion.p41_60",
    "vim-master.courses.lv1_motion.p61_80",
    "vim-master.courses.lv1_motion.p81_100",
  }),
}
