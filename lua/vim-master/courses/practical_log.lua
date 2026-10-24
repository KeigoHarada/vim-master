return {
  id = "practical_log",
  problems = {
    {
      id = "log_01",
      filetype = "text",
      cursor = { 1, 0 },
      initial = "[INFO] User logged in\n[ERROR] Connection failed\n[INFO] Cache cleared\n[ERROR] Timeout reached",
      target = "[ERROR] Connection failed\n[ERROR] Timeout reached",
      ideal_keys = ":v/ERROR/d<CR>",
      ideal_count = 11,
    },
  },
}
