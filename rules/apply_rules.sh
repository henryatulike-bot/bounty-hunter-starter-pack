#!/bin/bash

# Jarvis Free Core 规则应用脚本

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PARENT_DIR="$(dirname "$SCRIPT_DIR")"
WORKSPACE_DIR="$HOME/.openclaw/workspace"

echo "应用 Jarvis Free Core 规则..."
echo "=============================="

# 检查 OpenClaw 配置目录
OPENCLAW_CONFIG_DIR="$WORKSPACE_DIR/config"
if [ ! -d "$OPENCLAW_CONFIG_DIR" ]; then
    echo "创建 OpenClaw 配置目录..."
    mkdir -p "$OPENCLAW_CONFIG_DIR"
fi

# 复制规则文件到 OpenClaw 配置
echo "复制规则文件到 OpenClaw 配置..."
cp -f "$SCRIPT_DIR/evidence_first_rules.yaml" "$OPENCLAW_CONFIG_DIR/"
cp -f "$SCRIPT_DIR/model_routing_rules.yaml" "$OPENCLAW_CONFIG_DIR/"
cp -f "$SCRIPT_DIR/task_freeze_rules.yaml" "$OPENCLAW_CONFIG_DIR/"
cp -f "$SCRIPT_DIR/memory_discipline_rules.yaml" "$OPENCLAW_CONFIG_DIR/"

# 创建规则索引
echo "创建规则索引..."
cat > "$OPENCLAW_CONFIG_DIR/rules_index.yaml" << EOF
# Jarvis Free Core 规则索引
# 自动生成于 $(date)

rules:
  - name: evidence-first-rules
    file: evidence_first_rules.yaml
    enabled: true
    priority: 100

  - name: model-routing-rules
    file: model_routing_rules.yaml
    enabled: true
    priority: 90

  - name: task-freeze-rules
    file: task_freeze_rules.yaml
    enabled: true
    priority: 80

  - name: memory-discipline-rules
    file: memory_discipline_rules.yaml
    enabled: true
    priority: 70

activation:
  auto_load: true
  validation_on_startup: true
  reload_on_change: true

metadata:
  version: 1.0.0
  installed_date: $(date +%Y-%m-%d)
  source: Jarvis Free Core
EOF

# 验证规则文件
echo "验证规则文件..."
for rule_file in "$OPENCLAW_CONFIG_DIR"/*.yaml; do
    if [ -f "$rule_file" ]; then
        echo "验证: $(basename "$rule_file")"
        # 简单的 YAML 语法检查
        if python3 -c "import yaml; yaml.safe_load(open('$rule_file'))" 2>/dev/null; then
            echo "  ✅ 语法正确"
        else
            echo "  ❌ 语法错误"
            exit 1
        fi
    fi
done

# 创建应用完成标记
echo "创建应用完成标记..."
cat > "$OPENCLAW_CONFIG_DIR/.rules_applied" << EOF
Jarvis Free Core 规则已应用
应用时间: $(date)
版本: 1.0.0
规则文件:
  - evidence_first_rules.yaml
  - model_routing_rules.yaml
  - task_freeze_rules.yaml
  - memory_discipline_rules.yaml

重启 OpenClaw 服务以使规则生效:
  openclaw gateway restart
EOF

echo ""
echo "规则应用完成!"
echo "=============================="
echo "下一步:"
echo "1. 重启 OpenClaw 服务: openclaw gateway restart"
echo "2. 验证规则加载: openclaw rules status"
echo "3. 查看应用日志: tail -f ~/.openclaw/logs/openclaw.log"
echo ""
echo "规则文件位置: $OPENCLAW_CONFIG_DIR/"
echo "如需卸载，删除上述目录中的 .yaml 文件即可"