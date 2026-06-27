#!/usr/bin/env bash
# 把 cheat-on-skill 的各子 skill 软链到 ~/.claude/skills/
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.claude/skills"
mkdir -p "$DEST"
for d in "$ROOT"/skills/*/; do
  name="$(basename "$d")"
  ln -sfn "$d" "$DEST/$name"
  echo "linked: $name"
done
echo "完成。现在可以在 Claude Code 里说「我想找AI时代的高薪工作」触发 skill-init。"
