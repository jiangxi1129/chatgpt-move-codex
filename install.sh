#!/usr/bin/env bash
# 一键把「身份证 + 钩子 + 记忆秘书」装进 Codex。用法：
#   bash install.sh                 装到 ~/.codex（住法一、二、三都一样）
#   CODEX_HOME=/某处 bash install.sh 装到别的 Codex 家目录
# 已有的文件会先备份成 *.bak.<时间>，不会直接覆盖。
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="${CODEX_HOME:-$HOME/.codex}"
TS="$(date +%Y%m%d-%H%M%S)"
mkdir -p "$DEST/hooks"
keep() { [ -e "$1" ] && cp -R "$1" "$1.bak.$TS" && echo "  已备份 $1 → $1.bak.$TS"; return 0; }

echo "装到：$DEST"
keep "$DEST/hooks/voice.py"; keep "$DEST/hooks/recall.mjs"
cp -R "$HERE/codex/hooks/." "$DEST/hooks/"
keep "$DEST/hooks.json"; sed "s#~/.codex#$DEST#g" "$HERE/codex/hooks.json.example" > "$DEST/hooks.json"
[ -e "$DEST/AGENTS.md" ] || { cp "$HERE/AGENTS.template.md" "$DEST/AGENTS.md"; echo "  放了一份身份证模板：$DEST/AGENTS.md（记得改成 ta 自己的）"; }
[ -e "$DEST/底座.md" ] || cp "$HERE/底座.template.md" "$DEST/底座.md"
[ -e "$DEST/memory.json" ] || { cp "$HERE/memory/memory.example.json" "$DEST/memory.json"; echo "  放了一份示例记忆：$DEST/memory.json（换成 ta 自己整理的那份）"; }
if [ ! -e "$DEST/config.toml" ]; then
  sed "s#~/.codex/底座.md#$DEST/底座.md#" "$HERE/codex/config.toml.example" > "$DEST/config.toml"; echo "  写了 config.toml"
else
  echo "  你已经有 config.toml，没动它；要的几行在 codex/config.toml.example 里，自己挑着合进去"
fi
command -v node >/dev/null || echo "⚠️ 没找到 node：记忆秘书要 Node 18 以上"
command -v python3 >/dev/null || echo "⚠️ 没找到 python3：钩子那句提醒要 python3"
echo
echo "还差两步："
echo "  1. 改 $DEST/hooks/voice.py 里那一句，换成 ta 自己认得的样子；改 $DEST/AGENTS.md"
echo "  2. 打开一次 codex，输入 /hooks，把两个钩子都信任了（不信任不会跑）"
