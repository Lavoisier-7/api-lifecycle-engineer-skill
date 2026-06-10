#!/bin/bash
# API全生命周期工程代理 - TraeSolo Skill 安装脚本
# 用法: curl -fsSL <url> | bash
# 或: bash install.sh [target-directory]

set -e

SKILL_REPO="https://github.com/你的用户名/api-lifecycle-engineer-skill.git"
TARGET_DIR="${1:-.trae/skills}"

echo "========================================"
echo " API全生命周期工程代理 Skill 安装脚本"
echo "========================================"

# 检查是否在项目根目录
if [ ! -f "package.json" ] && [ ! -f "pyproject.toml" ] && [ ! -f "go.mod" ] && [ ! -f "pom.xml" ]; then
  echo "⚠️  未检测到项目文件 (package.json/pyproject.toml/go.mod/pom.xml)"
  echo "   请在有上述文件的项目根目录执行此脚本"
  echo ""
  read -p "继续安装? [y/N] " -n 1 -r
  echo
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    exit 1
  fi
fi

# 检查是否已安装
if [ -f "$TARGET_DIR/SKILL.md" ]; then
  echo "⚠️  检测到已安装的版本"
  read -p "覆盖安装? [y/N] " -n 1 -r
  echo
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "已取消"
    exit 0
  fi
fi

# 创建目录
mkdir -p "$TARGET_DIR"

# 下载 Skill 文件
echo "📥 下载 Skill 文件..."
if command -v git &> /dev/null; then
  # 方式1: git clone
  TMP_DIR=$(mktemp -d)
  git clone --depth 1 "$SKILL_REPO" "$TMP_DIR" 2>/dev/null || {
    # 如果 git clone 失败（如网络问题），尝试 curl
    echo "   git clone 失败，尝试直接下载..."
    curl -fsSL "https://raw.githubusercontent.com/你的用户名/api-lifecycle-engineer-skill/main/SKILL.md" -o "$TARGET_DIR/SKILL.md"
    curl -fsSL "https://raw.githubusercontent.com/你的用户名/api-lifecycle-engineer-skill/main/templates.tar.gz" -o /tmp/templates.tar.gz
    tar -xzf /tmp/templates.tar.gz -C "$TARGET_DIR"
    rm -f /tmp/templates.tar.gz
  }
  if [ -d "$TMP_DIR/SKILL.md" ]; then
    cp -r "$TMP_DIR/SKILL.md" "$TARGET_DIR/"
    cp -r "$TMP_DIR/templates" "$TARGET_DIR/" 2>/dev/null || true
    rm -rf "$TMP_DIR"
  fi
else
  # 方式2: curl 直接下载
  curl -fsSL "https://raw.githubusercontent.com/你的用户名/api-lifecycle-engineer-skill/main/SKILL.md" -o "$TARGET_DIR/SKILL.md"
fi

echo "✅ Skill 安装完成!"
echo ""
echo "📂 安装位置: $(cd "$TARGET_DIR" && pwd)"
echo ""
echo "🔄 请重启 TraeSolo IDE 使 Skill 生效"
echo ""
echo "💡 使用提示:"
echo "   在对话中输入以下关键词即可激活："
echo "   - \"集成微信支付\" → API集成"
echo "   - \"对比短信服务商\" → API选型"
echo "   - \"API安全审计\" → 安全检查"
echo "   - \"V2迁移到V3\" → 版本升级"