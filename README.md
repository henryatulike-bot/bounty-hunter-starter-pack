# 🚀 Bounty Hunter Starter Pack

**Automate GitHub Bounties with Evidence-First Discipline | 开源核心，证据优先的赏金自动化**

> **Transform GitHub bounty hunting from manual work to automated execution with proven rules that deliver results.**

## 🎯 30-Second Value Proposition

1. **Evidence-First Execution** - Never claim completion without public proof
2. **Smart Model Routing** - Fast chat for continuity, deep reasoning for complex tasks  
3. **Task Freeze Discipline** - Clear blockers, preserve recoverable state
4. **Memory Management** - Durable learning, lean active context

## ⚡ 30-Second Installation

```bash
git clone https://github.com/henrylu884-wq/bounty-hunter-starter-pack.git
cd bounty-hunter-starter-pack
./install.sh
# Restart OpenClaw: openclaw gateway restart
```

## ✅ Perfect For

- **Bounty Hunters** automating GitHub issue delivery workflows
- **OpenClaw Users** needing reliable execution patterns with evidence discipline
- **Agent Developers** building automation systems with smart model routing
- **Teams** requiring consistent task management and recoverable state

## ❌ Not For

- **Complete beginners** without OpenClaw setup experience
- **Users needing hand-holding support** (community support only)
- **Projects requiring custom development services**
- **Teams needing SLA-guaranteed uptime**

## What It Is

Bounty Hunter Starter Pack is a free, open-source OpenClaw skill package that provides essential execution rules and workflows for bounty hunters and automation agents. It implements evidence-first discipline, smart model routing, and reliable task management.

## Who It's For

- **Bounty hunters** automating delivery workflows
- **OpenClaw users** needing reliable execution patterns  
- **Agent developers** building automation systems
- **Teams** requiring consistent task management

## Install

### Quick Install
```bash
# Clone the repository
git clone https://github.com/henrylu884-wq/bounty-hunter-starter-pack.git
cd bounty-hunter-starter-pack

# Run installation script
./install.sh
```

### Manual Install (OpenClaw Skill)
1. Copy the `skills/` directory to your OpenClaw workspace:
   ```bash
   cp -r skills/ ~/.openclaw/workspace/
   ```
2. Restart OpenClaw service:
   ```bash
   openclaw gateway restart
   ```

## Quickstart

### 1. Apply Rules
```bash
cd ~/.openclaw/workspace/bounty-hunter-starter-pack
./rules/apply_rules.sh
```

### 2. Verify Installation
```bash
openclaw skills status | grep "bounty-hunter"
```

### 3. Start Using
The skill automatically applies when:
- Starting new bounty tasks
- Managing task state
- Handling evidence submission
- Routing complex reasoning tasks

## Skill Structure

```
bounty-hunter-starter-pack/
├── SKILL.md              # OpenClaw skill definition
├── README.md            # This file
├── LICENSE             # MIT License
├── install.sh          # Installation script
├── config.example.yaml # Configuration template
├── skills/             # OpenClaw skill directory
│   ├── bounty-hunter-starter/
│   │   ├── SKILL.md    # Skill metadata
│   │   ├── rules/      # Execution rules
│   │   └── workflows/  # Predefined workflows
└── docs/               # Documentation
    └── README.md       # Detailed docs
```

## Included Rules

### Evidence-First Execution
- Public proof required before claiming completion
- No placeholder evidence allowed
- Distinguish implemented vs verified

### Smart Model Routing  
- Main session stays on fast chat model
- Deep reasoning delegated to specialist agents
- Long-running tasks isolated

### Task Freeze Discipline
- Clear external vs technical blockers
- Preserve recoverable state
- Avoid repeated retries

### Memory Management
- Durable learning on task completion
- Separate storage by content type
- Keep active context lean

## Limits

### What's Included
- ✅ Open source execution rules
- ✅ Basic bounty workflows  
- ✅ Configuration examples
- ✅ MIT licensed code

### What's Not Included
- ❌ Private credentials or configurations
- ❌ Advanced automation tools
- ❌ Custom development services
- ❌ Priority support

## Support

- **GitHub Issues**: Bug reports and feature requests
- **Community**: OpenClaw Discord channel
- **Documentation**: See `docs/` directory

## License

MIT License - See [LICENSE](LICENSE) file for details.

---

*中文说明：Bounty Hunter Starter Pack 是一个免费的OpenClaw技能包，为赏金猎人提供基础执行规则和工作流。包含证据优先执行、智能模型路由、任务冻结纪律和内存管理规则。*
## Related OSS Skills
- Efficient Agent Ops (fixes heartbeat/overflow, reduces token usage): https://github.com/henrylu884-wq/efficient-agent-ops
- Autonomous Runner Ops (keeps tasks running despite heartbeat/overflow): https://github.com/henrylu884-wq/autonomous-runner-ops
