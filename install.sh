#!/usr/bin/env bash
# 将 6 个 skill 安装到 Claude Code 的 ~/.claude/skills/ 目录
# 用法: bash install.sh [target_dir]
# 默认 target_dir = ~/.claude/skills

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/skills"
TARGET_DIR="${1:-$HOME/.claude/skills}"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "❌ 错误：skills 目录不存在: $SOURCE_DIR"
  exit 1
fi

mkdir -p "$TARGET_DIR"

echo "📦 安装位置: $TARGET_DIR"
echo "----------------------------------"

for skill in "剧本分幕" "人物表演" "动作分镜" "中级分镜表" "高级分镜-无轴线"; do
  src="$SOURCE_DIR/$skill"
  dst="$TARGET_DIR/$skill"

  if [ -d "$dst" ]; then
    echo "⚠️  已存在，备份: $dst → ${dst}.bak.$(date +%s)"
    mv "$dst" "${dst}.bak.$(date +%s)"
  fi

  cp -r "$src" "$dst"
  echo "✅ $skill"
done

echo "----------------------------------"
echo "🎉 安装完成！重启 Claude Code 后按顺序调用："
echo "   /剧本分幕 → /人物表演 → /动作分镜 → /中级分镜表 → /高级分镜-无轴线"
