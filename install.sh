#!/usr/bin/env bash
# 安装 ui-style skill：克隆设计库到 ~/.claude/ui-styles，安装 skill，生成索引。
# 用法：bash install.sh
#   可选环境变量：
#     DESIGN_REPO  设计库 git 地址（默认 dddddps/awesome-design-md）
#     CLAUDE_DIR   Claude 配置目录（默认 ~/.claude）
set -euo pipefail

CLAUDE_DIR="${CLAUDE_DIR:-$HOME/.claude}"
DESIGN_REPO="${DESIGN_REPO:-https://github.com/dddddps/awesome-design-md.git}"
LIB_DIR="$CLAUDE_DIR/ui-styles"
SKILL_DIR="$CLAUDE_DIR/skills/ui-style"
HERE="$(cd "$(dirname "$0")" && pwd)"

echo "==> Claude 目录：$CLAUDE_DIR"

# 1) 设计库
if [ -d "$LIB_DIR/.git" ]; then
  echo "==> 设计库已存在，更新中：$LIB_DIR"
  git -C "$LIB_DIR" pull --ff-only
else
  echo "==> 克隆设计库到 $LIB_DIR"
  git clone --depth 1 "$DESIGN_REPO" "$LIB_DIR"
fi

# 2) 安装 skill
echo "==> 安装 skill 到 $SKILL_DIR"
mkdir -p "$SKILL_DIR"
cp "$HERE/skills/ui-style/SKILL.md" "$SKILL_DIR/SKILL.md"

# 3) 索引生成脚本 + 生成索引
cp "$HERE/build-index.py" "$LIB_DIR/build-index.py"
echo "==> 生成 INDEX.md"
python3 "$LIB_DIR/build-index.py"

echo
echo "✅ 完成。新开一个 Claude Code 会话即可使用："
echo "   例：「做个落地页，用 stripe 风格」/「有哪些 UI 风格可选？」"
