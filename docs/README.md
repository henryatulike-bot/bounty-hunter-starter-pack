# Jarvis Free Core 文档

## 概述

Jarvis Free Core 是一套 OpenClaw 执行规则包，帮助用户建立可靠、高效的工作流。所有规则都经过实际验证，安全透明。

## 包含规则

### 1. 证据优先执行规则 (Evidence-First Execution Rules)
确保所有重要任务都以外部证据为完成标准。

**核心规则:**
- 公开任务必须提供公开证据链接
- 禁止使用占位符证据
- 区分实现完成与验证完成
- 区分本地就绪与上线就绪
- 区分外部依赖与技术阻塞

**适用场景:**
- 赏金交付
- 公开项目发布
- 需要外部验证的任务

### 2. 模型路由规则 (Model Routing Rules)
智能路由模型使用，平衡速度与深度。

**核心规则:**
- 主会话使用快速模型保持连续性
- 深度推理任务委托给专业代理
- 长时间运行任务隔离执行
- 避免任务中途切换模型
- 心跳检查使用最小模型

**适用场景:**
- 多任务并行处理
- 需要深度推理的复杂问题
- 长时间运行的后台任务

### 3. 任务冻结规则 (Task Freeze Rules)
清晰管理阻塞任务，避免无效重试。

**核心规则:**
- 外部依赖阻塞时明确标记
- 技术问题阻塞时明确标记
- 提供恢复前提条件
- 保留可恢复状态
- 避免重复尝试

**适用场景:**
- 等待外部凭证
- 等待第三方服务
- 技术问题需要人工干预

### 4. 内存纪律规则 (Memory Discipline Rules)
管理会话内存，避免膨胀和性能下降。

**核心规则:**
- 重要任务结束时进行持久学习
- 区分不同记忆存储位置
- 避免长篇叙事日志
- 定期清理临时状态
- 保持活跃上下文精简

**适用场景:**
- 长期项目维护
- 多会话协作
- 性能敏感部署

## 安装指南

### 快速安装
```bash
# 下载并解压
curl -L https://github.com/yourusername/jarvis-free-core/archive/refs/heads/main.tar.gz | tar xz

# 进入目录
cd jarvis-free-core-main

# 运行安装脚本
./install.sh
```

### 手动安装
1. 复制 `rules/` 目录到你的 OpenClaw 工作区
2. 根据需要调整配置文件
3. 重启 OpenClaw 服务

## 配置说明

### 配置文件
安装后会在 `~/.openclaw/workspace/config/` 生成以下文件:
- `evidence_first_rules.yaml` - 证据优先规则
- `model_routing_rules.yaml` - 模型路由规则
- `task_freeze_rules.yaml` - 任务冻结规则
- `memory_discipline_rules.yaml` - 内存纪律规则
- `rules_index.yaml` - 规则索引

### 自定义配置
编辑 `config.yaml` 文件调整规则行为:
```yaml
# 规则启用/禁用
rules:
  evidence_first:
    enabled: true
    strict_mode: true
    
  model_routing:
    enabled: true
    default_model: "chat"
    
  task_freeze:
    enabled: true
    auto_detect_blockers: true
    
  memory_discipline:
    enabled: true
    max_context_size: 1000
```

## 使用示例

### 应用规则
```bash
# 应用所有规则
cd ~/.openclaw/workspace/jarvis-free-core
./rules/apply_rules.sh

# 重启 OpenClaw 服务
openclaw gateway restart
```

### 验证规则状态
```bash
# 查看规则状态
openclaw rules status

# 查看特定规则详情
openclaw rules show evidence-first-rules
```

### 临时禁用规则
```bash
# 编辑规则索引文件
vim ~/.openclaw/workspace/config/rules_index.yaml

# 将对应规则的 enabled 改为 false
# 然后重启 OpenClaw 服务
```

## 故障排除

### 常见问题

**Q: 规则没有生效**
A: 检查 OpenClaw 服务是否已重启，规则文件是否在正确位置。

**Q: 规则冲突**
A: 调整规则优先级或暂时禁用冲突规则。

**Q: 性能影响**
A: 规则执行有轻微开销，如影响性能可调整检查频率。

### 日志查看
```bash
# 查看 OpenClaw 日志
tail -f ~/.openclaw/logs/openclaw.log

# 过滤规则相关日志
grep "rule" ~/.openclaw/logs/openclaw.log
```

### 卸载
```bash
# 删除规则文件
rm -f ~/.openclaw/workspace/config/*.yaml
rm -f ~/.openclaw/workspace/config/.rules_applied

# 重启 OpenClaw 服务
openclaw gateway restart
```

## 更新与维护

### 检查更新
定期查看 GitHub 仓库获取更新。

### 版本兼容性
- 要求 OpenClaw 2026.3.2+
- 要求 Python 3.9+
- 支持 macOS 和 Linux

### 贡献指南
欢迎提交 Issue 和 Pull Request。

## 许可证
MIT License - 详见 LICENSE 文件。

## 支持
- GitHub Issues: 问题报告
- 文档: 本文件
- 社区: OpenClaw Discord