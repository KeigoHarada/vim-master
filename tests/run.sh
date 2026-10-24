#!/usr/bin/env bash
set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"

# plenary.nvim が存在しない場合は自動ダウンロード
if [ ! -d ".deps/plenary.nvim" ]; then
  echo "Cloning plenary.nvim for tests..."
  mkdir -p .deps
  git clone --depth 1 https://github.com/nvim-lua/plenary.nvim .deps/plenary.nvim
fi

echo "Running VimMaster unit tests with plenary.busted..."
NVIM_LOG_FILE=/dev/null nvim --headless -i NONE -u tests/minimal_init.lua -c "PlenaryBustedDirectory tests { minimal_init = 'tests/minimal_init.lua' }"
