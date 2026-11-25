#!/usr/bin/env bash
# 核对 $OAK_HOME 里的规则文件与本仓库完全一致；也可核对 Lead Bot 的 SOUL。
# 用法:
#   install/verify.sh                       核对规则目录
#   install/verify.sh --bot <bot文件夹> <角色>   例: --bot ~/.orca/bots/qa-lead qa-lead
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OAK_HOME="${OAK_HOME:-$HOME/.config/oak-v5}"

if command -v sha256sum >/dev/null 2>&1; then
  SHA() { sha256sum "$@" | awk '{print $1}'; }
else
  SHA() { shasum -a 256 "$@" | awk '{print $1}'; }
fi

if [ "${1:-}" = "--bot" ]; then
  BOT_DIR="${2:?缺少 Bot 文件夹}"; ROLE="${3:?缺少角色名}"
  SRC="$REPO_ROOT/leads/$ROLE/SOUL.md"
  [ -f "$SRC" ] || { echo "仓库里没有角色 $ROLE"; exit 2; }
  FOUND=""
  for name in SOUL.md soul.md Soul.md; do
    [ -f "$BOT_DIR/$name" ] && FOUND="$BOT_DIR/$name" && break
  done
  [ -n "$FOUND" ] || { echo "不一致：$BOT_DIR 里找不到 SOUL 文件"; exit 1; }
  if [ "$(SHA "$SRC")" = "$(SHA "$FOUND")" ]; then
    echo "一致：$FOUND = leads/$ROLE/SOUL.md"
  else
    echo "不一致：$FOUND 与 leads/$ROLE/SOUL.md 不同"; exit 1
  fi
  exit 0
fi

[ -d "$OAK_HOME" ] || { echo "不存在：$OAK_HOME，还没安装"; exit 1; }
FAIL=0
for d in oak crew templates leads; do
  while IFS= read -r -d '' f; do
    rel="${f#$REPO_ROOT/}"
    if [ ! -f "$OAK_HOME/$rel" ]; then echo "缺少：$rel"; FAIL=1
    elif [ "$(SHA "$f")" != "$(SHA "$OAK_HOME/$rel")" ]; then echo "不同：$rel"; FAIL=1
    fi
  done < <(find "$REPO_ROOT/$d" -type f -print0)
done
if [ "$(cat "$REPO_ROOT/VERSION")" != "$(cat "$OAK_HOME/VERSION" 2>/dev/null)" ]; then echo "版本号不同"; FAIL=1; fi

if [ "$FAIL" -eq 0 ]; then
  echo "一致：$OAK_HOME 与仓库 $(cat "$REPO_ROOT/VERSION") 完全相同"
else
  echo "核对失败，见上方列表"; exit 1
fi
