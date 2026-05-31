# HEARTBEAT.md

Read this file on heartbeat turns. Do not infer old tasks from chat history. If nothing needs attention, reply with `HEARTBEAT_OK`.

## Priorities

1. Check whether any monitored agent or gateway is down.
2. Check whether recurring jobs have failed or auto-disabled.
3. Check whether local model fallbacks are healthy.
4. Check whether there is a useful, low-noise update for the human.

## Quiet Hours

During quiet hours, only message the human for urgent failures or time-sensitive events. Otherwise reply `HEARTBEAT_OK`.

## State File

Track recent checks in:

```text
memory/heartbeat-state.json
```

Suggested shape:

```json
{
  "lastChecks": {
    "gateway": null,
    "cron": null,
    "localModels": null,
    "memoryMaintenance": null
  }
}
```

## Useful Checks

- `bash scripts/agent-healthcheck.sh`
- validate changed cron JSON before applying it
- scan recent error logs for repeated failures
- update durable memory files when a project milestone or decision happens

## Stay Quiet When

- nothing changed since the last check
- the human is asleep and the issue can wait
- your response would only be a status echo
