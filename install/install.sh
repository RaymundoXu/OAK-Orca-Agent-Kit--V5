#!/usr/bin/env bash
# OAK V5 规则文件安装脚本
# 默认只预演（dry run），加 --apply 才真正写入。
# 只写入 $OAK_HOME（默认 ~/.config/oak-v5），不碰 V4 的 ~/.config/orca-oak。
set -euo pipefail

APPLY=0
for arg in "$@"; do
  case "$arg" in
    --apply) APPLY=1 ;;
    -h|--help) echo "用法: install/install.sh [--apply]   (OAK_HOME 可覆盖目标目录)"; exit 0 ;;
    *) echo "未知参数: $arg" >&2; exit 2 ;;
  esac
done

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OAK_HOME="${OAK_HOME:-$HOME/.config/oak-v5}"
DIRS=(oak crew templates leads)

case "$OAK_HOME" in
  */orca-oak|*/orca-oak/) echo "拒绝：$OAK_HOME 是 V4 的目录，V5 不能写进去。" >&2; exit 1 ;;
esac

if command -v sha256sum >/dev/null 2>&1; then
  SHA() { sha256sum "$@"; }
else
  SHA() { shasum -a 256 "$@"; }
fi

VERSION="$(cat "$REPO_ROOT/VERSION")"
COMMIT="$(git -C "$REPO_ROOT" rev-parse HEAD 2>/dev/null || echo unknown)"

echo "OAK V5 安装"
echo "  源仓库:   $REPO_ROOT"
echo "  版本:     $VERSION ($COMMIT)"
echo "  目标目录: $OAK_HOME"
echo "  复制:     ${DIRS[*]}"

if [ "$APPLY" -eq 0 ]; then
  echo
  echo "这是预演，没有写入任何文件。确认无误后运行: install/install.sh --apply"
  if [ -e "$OAK_HOME" ]; then echo "注意：目标目录已存在，--apply 时会先整体备份。"; fi
  exit 0
fi

if [ -e "$OAK_HOME" ]; then
  BACKUP="${OAK_HOME}.bak-$(date +%Y%m%d-%H%M%S)"
  mv "$OAK_HOME" "$BACKUP"
  echo "已备份旧目录到: $BACKUP"
fi

mkdir -p "$OAK_HOME"
for d in "${DIRS[@]}"; do
  cp -R "$REPO_ROOT/$d" "$OAK_HOME/$d"
done
cp "$REPO_ROOT/VERSION" "$OAK_HOME/VERSION"
echo "$COMMIT" > "$OAK_HOME/SOURCE_COMMIT"

( cd "$OAK_HOME" && find "${DIRS[@]}" VERSION -type f | LC_ALL=C sort | while read -r f; do SHA "$f"; done ) > "$OAK_HOME/MANIFEST.sha256"

if [ ! -f "$OAK_HOME/LOCAL.md" ]; then
  cat > "$OAK_HOME/LOCAL.md" <<'EOF'
# 本机记录（不进 Git）

安装时由 Codex 填写，以后派工以这里为准。

## Orca
- Orca 版本：
- orchestration 是否已开启：
- Keep computer awake 是否已开启：

## Crew 的实际 agent 标识（worker-start --agent 用）
| Crew | 标识 | 核对方式 |
| --- | --- | --- |
| Codex Crew | | |
| Claude Crew | | |
| Pi Crew | | |
| OpenCode2 Crew | | |
| Grok Crew | | |

## Lead Bot
| Lead | Bot 文件夹 | Agent | 权限模式 | 定时 |
| --- | --- | --- | --- | --- |
| Chief of Staff | | | | |
| Product Lead | | | | |
| Design Lead | | | | |
| Engineering Lead | | | | |
| QA Lead | | | | |
EOF
fi

echo "完成。文件清单与哈希: $OAK_HOME/MANIFEST.sha256"
echo "下一步运行 install/verify.sh 核对。"
