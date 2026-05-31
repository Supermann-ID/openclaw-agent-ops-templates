# OpenClaw Agent Ops Templates

Reusable operating templates for people running personal AI agents with OpenClaw, local models, crons, messaging channels, and multi-machine setups.

This repository is intentionally practical. It focuses on the boring pieces that keep agent systems alive:

- health checks for gateways, agents, local models, and disk pressure
- heartbeat prompts that do useful background work without spamming people
- safe cron job templates with JSON validation
- lightweight memory files for agent continuity
- fallback-first operational patterns for local and cloud model chains

> This is a community template repo, not an official OpenClaw project.

## Why This Exists

Personal AI agents fail in dull ways: an OAuth token expires, a cron silently disables itself, a local model daemon stops, a messaging channel replies privately when you expected a visible reply, or a JSON blob gets pasted with one bad quote.

The goal here is to make those failures less mysterious and easier to prevent.

## Quick Start

Clone the repo:

```bash
git clone https://github.com/Supermann-ID/openclaw-agent-ops-templates.git
cd openclaw-agent-ops-templates
```

Run the health check:

```bash
bash scripts/agent-healthcheck.sh
```

Validate the included cron JSON:

```bash
bash scripts/validate-json.sh templates/cron/heartbeat-check.json
```

Copy the templates you want into your own OpenClaw workspace and customize the placeholders.

## Included Templates

| Path | Purpose |
| --- | --- |
| `scripts/agent-healthcheck.sh` | Checks OpenClaw CLI, gateway process, configured agents, crons, Ollama, disk space, and recent logs |
| `scripts/validate-json.sh` | Validates one or more JSON files with `jq` or Python |
| `templates/heartbeat.md` | A compact heartbeat prompt/checklist for proactive agents |
| `templates/cron/heartbeat-check.json` | Example cron job payload with safe placeholder values |
| `templates/agent-memory/` | Minimal memory, daily log, learnings, and error log structure |
| `docs/safety-model.md` | Practical safety rules for personal agent operations |
| `examples/openclaw-cron.md` | Copy-paste workflow for creating and validating cron jobs |

## Design Principles

1. **Prefer local checks first.** Most failures can be diagnosed from local process state, logs, config, and CLI output.
2. **Validate before running.** JSON and shell syntax should be checked before cron or config changes.
3. **Keep memory external.** Agents should write important state to files, not rely on chat history.
4. **Fail visibly but calmly.** Log technical details, but notify humans only when action is needed.
5. **Do not leak secrets.** Templates use placeholders only. Never publish real tokens, chat IDs, private hosts, or account-specific config.

## Example Health Check Output

```text
== OpenClaw Agent Ops Health Check ==
[ok] openclaw CLI found
[ok] openclaw version: 2026.5.28
[ok] gateway process appears to be running
[warn] ollama command not found
[ok] disk free: 183Gi
[ok] recent gateway log found
```

## What This Does Not Do

- It does not install OpenClaw.
- It does not manage secrets.
- It does not send messages on your behalf.
- It does not replace the official OpenClaw docs.

## License

MIT. Use it, modify it, and adapt it for your own agent setup.
