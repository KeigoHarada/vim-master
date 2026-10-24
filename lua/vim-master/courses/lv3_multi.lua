return {
  id = "lv3_multi",
  problems = {
    {
      id = "lv3_01",
      filetype = "python",
      cursor = { 1, 0 },
      initial = "import os\nimport sys\nimport time",
      target = "# import os\n# import sys\n# import time",
      ideal_keys = "<C-v>2jI# <Esc>",
      ideal_count = 8,
    },
    {
      id = "lv3_02",
      filetype = "python",
      cursor = { 1, 0 },
      initial = "items = [\n    1, 2,\n    3, 4\n]",
      target = "items = [ 1, 2, 3, 4 ]",
      ideal_keys = "3J",
      ideal_count = 2,
    },
  },
}
