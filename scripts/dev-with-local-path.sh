#!/usr/bin/env bash
# 本机 dev 启动包装：确保 Paperclip 进程能解析到 Python 3.10+ 与 pnpm/hermes。
# Hermes 适配器环境检测会执行 `python3 --version`，依赖此 PATH。
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MODE="${1:-watch}"

prepend_path() {
  local dir="$1"
  if [[ -d "$dir" ]]; then
    export PATH="$dir:$PATH"
  fi
}

prepend_path "${HOME}/miniconda3/bin"
prepend_path "${HOME}/.hermes/node/bin"
prepend_path "${HOME}/.local/bin"

cd "$REPO_ROOT"
exec pnpm --filter @paperclipai/server exec tsx ../scripts/dev-runner.ts "$MODE"
