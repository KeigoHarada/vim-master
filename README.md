# VimMaster

Vim/Neovim の無駄のない最短編集ストロークを、反復ドリル形式で身体に刷り込むための Neovim プラグインです。

`vimtutor` を終えたあとの「ついつい `hjkl` や Backspace を連打してしまう手癖」を脱却し、テキストオブジェクトや行内検索、マクロや Ex コマンドを瞬時に反射できる状態を目指します。

---

## 主な特徴

- ⚡ **ゼロセットアップ**: 外部ランタイム（Node.js, Rust等）や外部プラグイン不要。Neovim だけで即座に動作。
- 👁️ **実践的な左右分割ビュー**: 左側に作業バッファ、右側に目標テキストを完全プレーン表示。連動スクロール対応。
- 🎯 **手癖・ムダの可視化**: リザルト画面で「自分の打鍵キー列」と「模範の最短キー列」を上下に対比表示。Par（基準打鍵数）と解説も提示。
- 🔄 **反射の即時刷り込み**: リザルト確認後、ワンキー（`r`）で即座にリトライして最短手順を指に上書き。
- 🧠 **適応型ランダム出題**: 打鍵数オーバーやリセット回数の多い苦手問題を自動判定し、優先的に再出題。
- 📊 **学習統計**: 総打鍵数、クリア回数、自己ベスト記録を永続化して可視化（`:VimMaster stats`）。
- 🧩 **カスタムコース拡張**: 自分の練習したいコードや言語の独自問題を Lua ファイルで簡単に追加可能。

---

## 必要要件

- Neovim >= 0.8.0

---

## インストール

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "your-username/vim-master",
  cmd = { "VimMaster" },
  opts = {
    -- 必要に応じてオプションを指定
  },
}
```

### [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  "your-username/vim-master",
  config = function()
    require("vim-master").setup()
  end
}
```

---

## 使い方

### コマンド

| コマンド | 説明 |
| :--- | :--- |
| `:VimMaster` | コース選択メニュー（フローティングウィンドウ）を開く |
| `:VimMaster <course_id>` | 指定したコースを直接開始（例: `:VimMaster lv1_motion`） |
| `:VimMaster stats` | 学習記録・ベストスコア統計画面を表示 |

### ドリルプレイ中の操作

- **`<CR>`** (Enter): **判定（Submit）**  
  目標テキストと完全一致していればリザルト画面が表示されます。不一致の場合は編集を妨げずに下部に通知します。
- **`<C-c>r`**: **最初からやり直す（Reset）**  
  現在の問題を初期状態にリセットします。
- **`<C-c>q`**: **ドリル終了（Quit）**  
  ドリルを中止して元のエディタ画面に戻ります。

### リザルト画面での操作

- **`r`**: 同じ問題をもう一度リトライ（覚えた最短手順をすぐに反復練習）
- **`<CR>`** または **`n`**: 次の問題へ進む
- **`q`**: ドリルを終了する

---

## 収録コース（ビルトイン）

1. **`lv1_motion`**: Lv.1 行内移動・瞬発力 (`f`, `t`, `w`, `e`, `C`, `D`, クォート・括弧操作 — 全100問)
2. **`lv2_textobj`**: Lv.2 構造・テキストオブジェクト (`ci{`, `cit`, `daw`, `dap`, ドットの公式 `.`, 囲み・剥がし技 — 全100問)
3. **`lv3_multi`**: Lv.3 複数行・一括編集 (矩形選択 `<C-v>`, `cgn` 連続置換, `g<C-a>` 連番, `:norm`, `:sort`, マクロ — 全100問)
4. **`practical_refactor`**: 実践① コードリファクタリング (シグネチャ変更, ブロック移送)
5. **`practical_log`**: 実践② ログ解析・データ整形 (マクロ, `:g`, `:v`, `:s` 一括処理)

---

## 設定（オプション）

デフォルト設定は以下の通りです。`setup()` にテーブルを渡すことでカスタマイズできます。

```lua
require("vim-master").setup({
  keymaps = {
    submit = "<CR>",      -- 解答提出キー
    reset = "<C-c>r",     -- リセットキー
    quit = "<C-c>q",      -- 終了キー
  },
  ui = {
    border = "rounded",   -- メニューやリザルトのボーダー形式 ("single", "double", "rounded" など)
    width_ratio = 0.5,    -- ポップアップの横幅比率
  },
  -- 統計データの保存先
  storage_path = vim.fn.stdpath("data") .. "/vim-master/stats.json",
  -- 独自コースを配置するディレクトリ
  custom_courses_dir = vim.fn.stdpath("config") .. "/vim-master/courses",
})
```

---

## 独自コースの作成

`custom_courses_dir`（デフォルト: `~/.config/nvim/vim-master/courses/`）に `.lua` ファイルを配置するだけで、自動的に読み込まれます。

```lua
-- ~/.config/nvim/vim-master/courses/my_custom.lua
return {
  id = "my_custom",
  name = "My Custom Drill",
  description = "自分専用の練習コース",
  problems = {
    {
      id = "custom_01",
      title = "変数名のリネーム",
      mission = "old_name を new_name に変更せよ",
      filetype = "python",
      cursor = { 1, 0 },
      initial = "old_name = 10\nprint(old_name)",
      target = "new_name = 10\nprint(new_name)",
      ideal_keys = "*cgnnew_name<Esc>.",
      ideal_count = 16,
      explanation = "* と cgn、ドットリピートを使うと一瞬で置換できます。",
    },
  },
}
```

---

## テストの実行

Neovim プラグインの標準テストハーネスである [plenary.nvim](https://github.com/nvim-lua/plenary.nvim)（busted）を採用しています。

付属のテスト実行スクリプト（`tests/run.sh`）を使用すると、初回のみ自動的に `.deps/plenary.nvim` を浅くクローンして即座にテストを実行します。

```bash
# テストの実行（自動で依存を準備して実行）
./tests/run.sh

# または直接 Neovim から実行
nvim --headless -u tests/minimal_init.lua -c "PlenaryBustedDirectory tests { minimal_init = 'tests/minimal_init.lua' }"
```
