# Agent Ops Safety Model

Personal agents are powerful because they sit close to private data, local files, messaging channels, calendars, browsers, and developer tools. That also means operational mistakes can become privacy mistakes.

Use these rules as the default safety layer for OpenClaw-style personal agents.

## Public vs Private Boundaries

Safe to automate:

- reading local logs and process status
- checking disk, memory, model daemons, and cron state
- validating JSON and shell syntax
- updating internal notes and project memory
- restarting local services when the owner has approved that behavior

Ask before:

- sending emails, texts, posts, or public messages
- publishing repositories or changing visibility
- deleting data without a recoverable backup
- using credentials in a new system
- exposing private chat IDs, hostnames, tokens, or account details

## Secrets Rule

Never commit:

- API keys
- OAuth tokens
- bot tokens
- private chat IDs
- private hostnames or IPs
- account numbers
- production config files

Use placeholders like:

```text
YOUR_TELEGRAM_CHAT_ID
YOUR_OPENAI_API_KEY
YOUR_AGENT_NAME
YOUR_GATEWAY_URL
```

## Validation Rule

Before applying config or cron changes:

```bash
bash scripts/validate-json.sh path/to/file.json
bash -n path/to/script.sh
```

If validation fails, fix locally before touching the running system.

## Messaging Rule

In any platform where final assistant text may not be visible to the source conversation, use the platform's explicit send tool for user-visible replies.

Do not rely on private final responses when the human expects a chat message.

## Memory Rule

Important state should be written to durable files:

- daily notes for raw events
- long-term memory for distilled facts
- learnings for corrections and best practices
- errors for failures and fixes
- project state for current work

Agents restart. Files remain.
