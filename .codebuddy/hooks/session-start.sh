#!/usr/bin/env bash
# SessionStart Hook —— 自动注入项目上下文到会话
#
# 作用：新会话启动时自动读取 MEMORY / progress / CHANGELOG 并注入 Agent 上下文，
#       将"会话启动必读"从自律机制升级为系统强制注入，避免 Master（刘备）失忆。
# 机制：SessionStart 事件的 stdout 会被 CodeBuddy 直接注入为会话上下文
#       （该事件区别于其他事件：其他事件的 stdout 仅在 transcript 显示，不进入上下文）。
# 触发：startup / resume / clear / compact 四类启动均触发（见 settings.json matcher）。
set -euo pipefail

PROJECT_DIR="${CODEBUDDY_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}"

# emit <相对路径> [行数限制，0=全量]
emit() {
  local rel="$1" limit="${2:-0}"
  local full="$PROJECT_DIR/$rel"
  if [ -f "$full" ]; then
    echo "----- $rel -----"
    if [ "$limit" -gt 0 ]; then
      tail -n "$limit" "$full"
    else
      cat "$full"
    fi
    echo ""
  fi
}

echo "===== 会话启动上下文（SessionStart Hook 自动注入，无需手动重复读取）====="
echo ""
emit ".codebuddy/MEMORY.md"
emit "docs/status/progress.md" 80
emit "CHANGELOG.md"
echo "===== 上下文注入结束 ====="
