# Jarvis Free Core

公共安全的OpenClaw执行规则包，适用于所有用户。

## 包含内容

### 核心执行规则
- evidence-first execution rules - 证据优先执行规则
- model-routing rules - 模型路由规则
- task freeze rules - 任务冻结规则
- memory writing / compaction control - 内存写入/压缩控制

### 完整文件结构
```
jarvis-free-core/
├── README.md          # 本文件
├── LICENSE           # MIT许可证
├── VERSION          # 版本信息
├── install.sh       # 安装脚本
├── config.example.yaml # 配置文件示例
├── rules/           # 规则文件目录
│   ├── evidence_first_rules.yaml
│   ├── model_routing_rules.yaml
│   ├── task_freeze_rules.yaml
│   ├── memory_discipline_rules.yaml
│   └── apply_rules.sh
└── docs/            # 文档目录
    └── README.md    # 详细文档
```

### 安装说明
```bash
# 快速安装
curl -L https://github.com/yourusername/jarvis-free-core/archive/refs/heads/main.tar.gz | tar xz
cd jarvis-free-core-main
./install.sh

# 或手动安装
1. 复制 rules/ 目录到你的OpenClaw工作区
2. 根据需要调整配置文件
3. 重启OpenClaw服务
```

### 使用示例
```bash
# 应用所有规则
cd ~/.openclaw/workspace/jarvis-free-core
./rules/apply_rules.sh

# 重启OpenClaw服务
openclaw gateway restart

# 查看规则状态
openclaw rules status
```

## 边界说明
- 不包含私有凭证或配置
- 不包含特定工作流预设
- 不包含高级自动化工具
- 仅提供基础执行框架
- 需要OpenClaw 2026.3.2+

## 许可证
MIT License - 可自由使用、修改、分发

## 支持
- 查看详细文档: docs/README.md
- 报告问题: GitHub Issues
- 社区支持: OpenClaw Discord