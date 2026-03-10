---
name: bounty-hunter-starter
description: Free open-source execution rules and workflows for bounty hunters and automation agents. Provides evidence-first discipline, smart model routing, and reliable task management.
category: bounty-automation
author: henrylu884-wq
version: 1.0.0
license: MIT
compatibility: openclaw>=2026.3.2
dependencies: []
---

# Bounty Hunter Starter Pack

## Quick Start

1. **Install**:
   ```bash
   git clone https://github.com/henrylu884-wq/bounty-hunter-starter-pack.git
   cd bounty-hunter-starter-pack
   ./install.sh
   ```

2. **Apply Rules**:
   ```bash
   ./rules/apply_rules.sh
   ```

3. **Restart OpenClaw**:
   ```bash
   openclaw gateway restart
   ```

## Included Rules

### Evidence-First Rules
- `public-proof-required`: Public tasks must provide public evidence links
- `no-placeholder-proof`: No placeholder evidence allowed
- `implemented-vs-verified`: Distinguish implementation from verification
- `local-vs-live-ready`: Separate local readiness from live deployment

### Model Routing Rules
- `main-session-fast-model`: Keep main session on fast chat model
- `delegate-deep-reasoning`: Delegate complex tasks to specialist agents
- `isolate-long-running-tasks`: Isolate tasks >30 minutes
- `avoid-model-switching-mid-task`: Don't switch models during active tasks

### Task Freeze Rules
- `freeze-on-external-blocker`: Mark tasks blocked by external dependencies
- `freeze-on-technical-blocker`: Mark tasks blocked by technical issues
- `record-resume-prerequisites`: Document requirements for resuming
- `preserve-recoverable-state`: Save state for recovery

### Memory Discipline Rules
- `durable-learning-on-task-end`: Extract lessons at task completion
- `separate-memory-storage`: Store different content types appropriately
- `avoid-long-narrative-logs`: Keep logs concise
- `keep-active-context-lean`: Maintain small active context

## Configuration

Default configuration is in `config.example.yaml`. Copy to `config.yaml` and customize:

```yaml
evidence_first:
  enabled: true
  strict_mode: false
  
model_routing:
  enabled: true
  main_session_default: "chat"
  
task_freeze:
  enabled: true
  auto_detect_blockers: true
  
memory_discipline:
  enabled: true
  max_active_context_size: 1000
```

## Workflows

### Bounty Delivery Workflow
1. Claim bounty with implementation plan
2. Implement solution locally
3. Create public proof (gist, PR, etc.)
4. Submit delivery with evidence links
5. Generate proof payload

### Task Recovery Workflow
1. Detect blocker type (external/technical)
2. Freeze task with prerequisites
3. Preserve recoverable state
4. Resume when prerequisites met

## Examples

### Applying Evidence-First Rule
```bash
# The rule automatically validates bounty submissions
openclaw rules apply evidence-first-rules
```

### Checking Rule Status
```bash
openclaw rules status
openclaw rules show evidence-first-rules
```

## Troubleshooting

### Rule Not Applying
- Check OpenClaw service is running: `openclaw gateway status`
- Verify skill is installed: `openclaw skills list | grep bounty-hunter`
- Check configuration: `cat ~/.openclaw/workspace/config/rules_index.yaml`

### Performance Issues
- Disable non-essential rules in configuration
- Increase check interval in performance settings
- Enable caching if available

## Updates
Check GitHub repository for updates:
```bash
cd ~/.openclaw/workspace/bounty-hunter-starter-pack
git pull origin main
./install.sh
openclaw gateway restart
```

## Support
- GitHub: https://github.com/henrylu884-wq/bounty-hunter-starter-pack
- Issues: https://github.com/henrylu884-wq/bounty-hunter-starter-pack/issues
- OpenClaw Discord: Community support channel