#!/bin/bash

# Jarvis Free Core 安装脚本

set -e

echo "开始安装 Jarvis Free Core..."
echo "=============================="

# 检查 OpenClaw 工作区
if [ ! -d "$HOME/.openclaw/workspace" ]; then
    echo "错误: 未找到 OpenClaw 工作区"
    echo "请先安装并配置 OpenClaw"
    exit 1
fi

WORKSPACE_DIR="$HOME/.openclaw/workspace"
INSTALL_DIR="$WORKSPACE_DIR/jarvis-free-core"

echo "工作区目录: $WORKSPACE_DIR"
echo "安装目录: $INSTALL_DIR"

# 创建安装目录
mkdir -p "$INSTALL_DIR"

# 复制规则文件
echo "复制规则文件..."
cp -r rules "$INSTALL_DIR/"
cp -r docs "$INSTALL_DIR/"

# 复制配置文件
echo "复制配置文件..."
cp config.example.yaml "$INSTALL_DIR/config.yaml"

# 设置权限
chmod +x "$INSTALL_DIR/rules/apply_rules.sh"

echo ""
echo "安装完成!"
echo "=============================="
echo "下一步:"
echo "1. 编辑配置文件: $INSTALL_DIR/config.yaml"
echo "2. 应用规则: cd $INSTALL_DIR && ./rules/apply_rules.sh"
echo "3. 重启 OpenClaw 服务: openclaw gateway restart"
echo ""
echo "如需帮助，请查看文档: $INSTALL_DIR/docs/README.md"