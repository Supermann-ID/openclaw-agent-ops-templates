# Safe OpenClaw Cron Workflow

Use this workflow before adding or updating a cron job.

## 1. Start From A Template

Copy `templates/cron/heartbeat-check.json` into a scratch file and replace all placeholders.

## 2. Validate JSON

```bash
bash scripts/validate-json.sh path/to/job.json
```

## 3. Review For Secrets

```bash
grep -Ei 'token|secret|api[_-]?key|password' path/to/job.json
```

If the grep returns a real secret, remove it before continuing.

## 4. Add The Job

Check the current OpenClaw CLI help for the exact command supported by your installed version:

```bash
openclaw cron --help
```

Then add or update the job using the validated JSON file.

## 5. Verify

```bash
openclaw cron list
bash scripts/agent-healthcheck.sh
```

If the job posts to a chat surface, confirm that the message is visible in the expected destination.
