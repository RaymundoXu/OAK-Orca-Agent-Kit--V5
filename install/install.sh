#!/usr/bin/env bash
# OAK V5 rules installer / OAK V5 规则安装脚本
# Dry run by default; add --apply to write. Writes only to $OAK_HOME (default ~/.config/oak-v5).
# 默认只预演；加 --apply 才写入。只写入 $OAK_HOME（默认 ~/.config/oak-v5）。
# Usage / 用法: install/install.sh [--lang en|zh-CN] [--apply]
set -euo pipefail

APPLY=0
LANG_CHOICE="en"
while [ $# -gt 0 ]; do
  case "$1" in
    --apply) APPLY=1 ;;
    --lang) shift; LANG_CHOICE="${1:-}" ;;
    --lang=*) LANG_CHOICE="${1#--lang=}" ;;
    -h|--help) echo "Usage: install/install.sh [--lang en|zh-CN] [--apply]   (OAK_HOME overrides the target)"; exit 0 ;;
    *) echo "Unknown argument / 未知参数: $1" >&2; exit 2 ;;
  esac
  shift
done
case "$LANG_CHOICE" in en|zh-CN) ;; *) echo "--lang must be en or zh-CN / --lang 只能是 en 或 zh-CN" >&2; exit 2 ;; esac

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OAK_HOME="${OAK_HOME:-$HOME/.config/oak-v5}"
DIRS=(oak crew templates leads)

case "$OAK_HOME" in
  */orca-oak|*/orca-oak/) echo "Refused: $OAK_HOME looks like an older OAK directory. / 拒绝：这是旧版 OAK 的目录。" >&2; exit 1 ;;
esac

if command -v sha256sum >/dev/null 2>&1; then SHA() { sha256sum "$@"; }; else SHA() { shasum -a 256 "$@"; }; fi

# Print "source<TAB>target" pairs for the chosen language.
# 输出所选语言的“源文件<TAB>目标路径”对照表。
plan() {
  ( cd "$REPO_ROOT" && find "${DIRS[@]}" -type f | LC_ALL=C sort ) | while read -r f; do
    case "$f" in
      *.zh-CN.md)
        if [ "$LANG_CHOICE" = "zh-CN" ]; then printf '%s\t%s\n' "$f" "${f%.zh-CN.md}.md"; fi ;;
      *.md)
        if [ "$LANG_CHOICE" = "zh-CN" ] && [ -f "$REPO_ROOT/${f%.md}.zh-CN.md" ]; then :; else printf '%s\t%s\n' "$f" "$f"; fi ;;
      *) printf '%s\t%s\n' "$f" "$f" ;;
    esac
  done
}

VERSION="$(cat "$REPO_ROOT/VERSION")"
COMMIT="$(git -C "$REPO_ROOT" rev-parse HEAD 2>/dev/null || echo unknown)"
COUNT="$(plan | wc -l | tr -d ' ')"

echo "OAK V5 install"
echo "  source / 源仓库:   $REPO_ROOT"
echo "  version / 版本:    $VERSION ($COMMIT)"
echo "  language / 语言:   $LANG_CHOICE"
echo "  target / 目标目录: $OAK_HOME"
echo "  files / 文件数:    $COUNT"

if [ "$APPLY" -eq 0 ]; then
  echo
  echo "Dry run: nothing written. Run again with --apply. / 预演：没有写入任何文件。确认后加 --apply 再运行。"
  if [ -e "$OAK_HOME" ]; then echo "Note: target exists and will be backed up first. / 注意：目标目录已存在，--apply 时会先整体备份。"; fi
  exit 0
fi

LOCAL_KEEP=""
if [ -e "$OAK_HOME" ]; then
  BACKUP="${OAK_HOME}.bak-$(date +%Y%m%d-%H%M%S)"
  mv "$OAK_HOME" "$BACKUP"
  echo "Backed up existing directory to / 已备份旧目录到: $BACKUP"
  if [ -f "$BACKUP/LOCAL.md" ]; then LOCAL_KEEP="$BACKUP/LOCAL.md"; fi
fi

mkdir -p "$OAK_HOME"
plan | while IFS="$(printf '\t')" read -r src dst; do
  mkdir -p "$OAK_HOME/$(dirname "$dst")"
  cp "$REPO_ROOT/$src" "$OAK_HOME/$dst"
done
cp "$REPO_ROOT/VERSION" "$OAK_HOME/VERSION"
echo "$COMMIT" > "$OAK_HOME/SOURCE_COMMIT"
echo "$LANG_CHOICE" > "$OAK_HOME/LANG"

( cd "$OAK_HOME" && find "${DIRS[@]}" VERSION LANG -type f | LC_ALL=C sort | while read -r f; do SHA "$f"; done ) > "$OAK_HOME/MANIFEST.sha256"

if [ -n "$LOCAL_KEEP" ]; then
  cp "$LOCAL_KEEP" "$OAK_HOME/LOCAL.md"
  echo "Kept existing LOCAL.md / 保留了原有的 LOCAL.md"
else
  cat > "$OAK_HOME/LOCAL.md" <<'EOF'
# LOCAL.md — machine-local record (never commit) / 本机记录（不进 Git）

Filled in by Codex during installation. Routing uses these values.
安装时由 Codex 填写，以后派工以这里为准。

## Owner
- Timezone / 时区:
- Language / 语言:
- Away days (Class B clock pauses) / 休假日（B 类暂停计时）:

## GitHub Project
- Project owner/number / Project 编号:
- Field IDs / 字段 ID:

## Orca
- Version / 版本:
- Orchestration enabled / 已开启 orchestration:
- Keep computer awake or Remote Orca Server / 运行方式:

## Crew agent identifiers (for worker-start --agent) / Crew 的 agent 标识
| Crew | Identifier / 标识 | Declared model / 声明的模型 | How verified / 核对方式 |
| --- | --- | --- | --- |
| Codex Crew | | | |
| Claude Crew | | | |
| Pi Crew | | | |
| OpenCode2 Crew | | | |
| Grok Crew | | | |

## Lead bots / Lead Bot
| Lead | Bot folder / 文件夹 | Agent | Permission mode / 权限模式 | Schedules / 定时 |
| --- | --- | --- | --- | --- |
| Chief of Staff | | | | |
| Product Lead | | | | |
| Design Lead | | | | |
| Engineering Lead | | | | |
| QA Lead | | | | |
EOF
fi

echo "Done. Manifest / 文件清单与哈希: $OAK_HOME/MANIFEST.sha256"
echo "Next: install/verify.sh / 下一步运行 install/verify.sh 核对。"
