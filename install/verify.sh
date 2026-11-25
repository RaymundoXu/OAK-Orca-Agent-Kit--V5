#!/usr/bin/env bash
# Verify the deployed rules match this repository; optionally verify a Lead bot's SOUL.
# 核对已部署的规则与本仓库一致；也可以核对某个 Lead Bot 的 SOUL。
# Usage / 用法:
#   install/verify.sh [--lang en|zh-CN]
#   install/verify.sh [--lang en|zh-CN] --bot <bot folder> <role>    e.g. --bot ~/.orca/bots/qa-lead qa-lead
# Language defaults to the one recorded at install ($OAK_HOME/LANG). / 语言默认取安装时记录的值。
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OAK_HOME="${OAK_HOME:-$HOME/.config/oak-v5}"
DIRS=(oak crew templates leads)
LANG_CHOICE=""
BOT_DIR=""; ROLE=""

while [ $# -gt 0 ]; do
  case "$1" in
    --lang) shift; LANG_CHOICE="${1:-}" ;;
    --lang=*) LANG_CHOICE="${1#--lang=}" ;;
    --bot) BOT_DIR="${2:?missing bot folder}"; ROLE="${3:?missing role}"; shift 2 ;;
    *) echo "Unknown argument / 未知参数: $1" >&2; exit 2 ;;
  esac
  shift
done
[ -n "$LANG_CHOICE" ] || LANG_CHOICE="$(cat "$OAK_HOME/LANG" 2>/dev/null || echo en)"
case "$LANG_CHOICE" in en|zh-CN) ;; *) echo "--lang must be en or zh-CN" >&2; exit 2 ;; esac

if command -v sha256sum >/dev/null 2>&1; then SHA() { sha256sum "$@" | awk '{print $1}'; }; else SHA() { shasum -a 256 "$@" | awk '{print $1}'; }; fi

# Source file in the repo for a canonical path, in the chosen language.
# 按所选语言，找出某个标准路径在仓库里对应的源文件。
src_for() {
  local p="$1"
  if [ "$LANG_CHOICE" = "zh-CN" ] && [ "${p%.md}" != "$p" ] && [ -f "$REPO_ROOT/${p%.md}.zh-CN.md" ]; then
    echo "$REPO_ROOT/${p%.md}.zh-CN.md"
  else
    echo "$REPO_ROOT/$p"
  fi
}

if [ -n "$BOT_DIR" ]; then
  SRC="$(src_for "leads/$ROLE/SOUL.md")"
  [ -f "$SRC" ] || { echo "No such role in repo / 仓库里没有这个角色: $ROLE"; exit 2; }
  FOUND=""
  for name in SOUL.md soul.md Soul.md; do [ -f "$BOT_DIR/$name" ] && FOUND="$BOT_DIR/$name" && break; done
  [ -n "$FOUND" ] || { echo "MISMATCH / 不一致: no SOUL file in $BOT_DIR"; exit 1; }
  if [ "$(SHA "$SRC")" = "$(SHA "$FOUND")" ]; then
    echo "MATCH / 一致: $FOUND = ${SRC#$REPO_ROOT/}"
  else
    echo "MISMATCH / 不一致: $FOUND differs from ${SRC#$REPO_ROOT/}"; exit 1
  fi
  exit 0
fi

[ -d "$OAK_HOME" ] || { echo "Not installed / 还没安装: $OAK_HOME"; exit 1; }
FAIL=0
# Every canonical file expected for this language must exist and match.
# 所选语言应有的每个标准文件都必须存在且一致。
while read -r rel; do
  case "$rel" in *.zh-CN.md) continue ;; esac
  src="$(src_for "$rel")"
  if [ ! -f "$OAK_HOME/$rel" ]; then echo "MISSING / 缺少: $rel"; FAIL=1
  elif [ "$(SHA "$src")" != "$(SHA "$OAK_HOME/$rel")" ]; then echo "DIFFERS / 不同: $rel"; FAIL=1
  fi
done < <( cd "$REPO_ROOT" && find "${DIRS[@]}" -type f | LC_ALL=C sort )
# Nothing extra should have been deployed (e.g. leftover *.zh-CN.md).
# 不应有多余的文件（例如残留的 *.zh-CN.md）。
while read -r rel; do
  case "$rel" in *.zh-CN.md) echo "UNEXPECTED / 多余: $rel"; FAIL=1 ;; esac
done < <( cd "$OAK_HOME" && find "${DIRS[@]}" -type f )
[ "$(cat "$REPO_ROOT/VERSION")" = "$(cat "$OAK_HOME/VERSION" 2>/dev/null)" ] || { echo "VERSION differs / 版本号不同"; FAIL=1; }
[ "$LANG_CHOICE" = "$(cat "$OAK_HOME/LANG" 2>/dev/null)" ] || { echo "LANG differs / 语言不同"; FAIL=1; }

if [ "$FAIL" -eq 0 ]; then
  echo "MATCH / 一致: $OAK_HOME = repo $(cat "$REPO_ROOT/VERSION") ($LANG_CHOICE)"
else
  echo "Verification failed, see above / 核对失败，见上方列表"; exit 1
fi
