local config = require("vim-master.config")
local storage = require("vim-master.storage")

describe("vim-master.storage", function()
  local test_dir = vim.fn.tempname()
  local test_path = test_dir .. "/test_stats.json"

  before_each(function()
    pcall(vim.fn.delete, test_path)
    config.setup({
      storage_path = test_path,
    })
    storage.data = {
      total_keys = 0,
      problems = {},
    }
  end)

  it("starts with clean state", function()
    assert.are.equal(0, storage.data.total_keys)
    assert.are.equal(0, vim.tbl_count(storage.data.problems))
  end)

  it("computes default weight 3.0 for unseen problems", function()
    local weight = storage.get_weight("unseen_problem_id", 10)
    assert.are.equal(3.0, weight)
  end)

  it("records failed / uncompleted attempts", function()
    storage.record_attempt("prob_01", 15, 5000, false, 5)
    assert.are.equal(15, storage.data.total_keys)

    local rec = storage.data.problems["prob_01"]
    assert.is_not_nil(rec)
    assert.are.equal(1, rec.attempts)
    assert.are.equal(0, rec.cleared_count)
    assert.are.equal(15, rec.last_keys)
    assert.is_nil(rec.best_keys)
  end)

  it("records successful clear and calculates best keys and time", function()
    -- 初回クリア
    storage.record_attempt("prob_01", 12, 4000, true, 5)
    local rec = storage.data.problems["prob_01"]
    assert.are.equal(1, rec.cleared_count)
    assert.are.equal(12, rec.best_keys)
    assert.are.equal(4000, rec.best_time_ms)

    -- より良いスコアでクリア
    storage.record_attempt("prob_01", 6, 2000, true, 5)
    rec = storage.data.problems["prob_01"]
    assert.are.equal(2, rec.cleared_count)
    assert.are.equal(6, rec.best_keys)
    assert.are.equal(2000, rec.best_time_ms)

    -- 悪いスコアでクリア (ベストは維持される)
    storage.record_attempt("prob_01", 8, 3000, true, 5)
    rec = storage.data.problems["prob_01"]
    assert.are.equal(6, rec.best_keys)
    assert.are.equal(2000, rec.best_time_ms)
    assert.are.equal(8, rec.last_keys)
  end)

  it("calculates adaptive weights based on keystroke ratio", function()
    -- 比率 3.0 > 2.0 -> 重み 2.5
    storage.record_attempt("heavy", 15, 3000, true, 5)
    assert.are.equal(2.5, storage.get_weight("heavy", 5))

    -- 比率 1.6 > 1.2 -> 重み 1.5
    storage.record_attempt("medium", 8, 2000, true, 5)
    assert.are.equal(1.5, storage.get_weight("medium", 5))

    -- 比率 1.0 <= 1.2 -> 重み 0.5
    storage.record_attempt("expert", 5, 1000, true, 5)
    assert.are.equal(0.5, storage.get_weight("expert", 5))
  end)

  it("persists to file and reloads properly", function()
    storage.record_attempt("prob_persisted", 10, 1500, true, 6)
    assert.are.equal(1, vim.fn.filereadable(test_path))

    -- メモリをクリアしてロード
    storage.data = { total_keys = 0, problems = {} }
    storage.load()

    assert.are.equal(10, storage.data.total_keys)
    assert.is_not_nil(storage.data.problems["prob_persisted"])
    assert.are.equal(10, storage.data.problems["prob_persisted"].best_keys)
  end)

  after_each(function()
    pcall(vim.fn.delete, test_dir, "rf")
  end)
end)
