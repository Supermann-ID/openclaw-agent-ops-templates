#!/usr/bin/env bash
set -euo pipefail

OPENCLAW_HOME="${OPENCLAW_HOME:-$HOME/.openclaw}"
MIN_DISK_GIB="${MIN_DISK_GIB:-10}"

ok() {
  printf '[ok] %s\n' "$1"
}

warn() {
  printf '[warn] %s\n' "$1"
}

fail() {
  printf '[fail] %s\n' "$1"
}

section() {
  printf '\n== %s ==\n' "$1"
}

kib_to_gib() {
  awk "BEGIN { printf \"%.0f\", $1 / 1024 / 1024 }"
}

section "OpenClaw Agent Ops Health Check"

if command -v openclaw >/dev/null 2>&1; then
  ok "openclaw CLI found: $(command -v openclaw)"
  if version="$(openclaw --version 2>/dev/null)"; then
    ok "openclaw version: $version"
  else
    warn "openclaw CLI exists but version check failed"
  fi
else
  warn "openclaw CLI not found"
fi

section "Gateway"

if ps -eo command | grep -E '[o]penclaw.*gateway|[o]penclaw-gateway' >/dev/null 2>&1; then
  ok "gateway process appears to be running"
else
  warn "gateway process not found"
fi

if [ -d "$OPENCLAW_HOME/logs" ]; then
  latest_log="$(find "$OPENCLAW_HOME/logs" -type f -name '*.log' -o -name '*.err.log' 2>/dev/null | head -n 1 || true)"
  if [ -n "$latest_log" ]; then
    ok "log directory present: $OPENCLAW_HOME/logs"
  else
    warn "log directory exists but no .log files were found"
  fi
else
  warn "log directory not found: $OPENCLAW_HOME/logs"
fi

section "Agents"

if command -v openclaw >/dev/null 2>&1 && agents="$(openclaw agents list 2>/dev/null)"; then
  ok "agent list command succeeded"
  printf '%s\n' "$agents" | sed 's/^/  /'
elif [ -d "$OPENCLAW_HOME/agents" ]; then
  ok "agents directory found"
  find "$OPENCLAW_HOME/agents" -maxdepth 1 -mindepth 1 -type d -print | sed 's/^/  /'
else
  warn "could not list agents through CLI or filesystem"
fi

section "Cron"

cron_file="$OPENCLAW_HOME/cron/jobs.json"
if [ -f "$cron_file" ]; then
  if command -v jq >/dev/null 2>&1; then
    jq empty "$cron_file"
    ok "cron JSON is valid: $cron_file"
    disabled_count="$(jq '[.. | objects | select(has("enabled") and .enabled == false)] | length' "$cron_file")"
    if [ "$disabled_count" = "0" ]; then
      ok "no disabled cron jobs detected"
    else
      warn "disabled cron-like entries detected: $disabled_count"
    fi
  else
    python3 -m json.tool "$cron_file" >/dev/null
    ok "cron JSON is valid: $cron_file"
    warn "install jq for richer cron checks"
  fi
else
  warn "cron jobs file not found: $cron_file"
fi

section "Local Models"

if command -v ollama >/dev/null 2>&1; then
  ok "ollama CLI found"
  if ollama list >/dev/null 2>&1; then
    ok "ollama responded to list"
  else
    warn "ollama CLI found but daemon did not respond"
  fi
else
  warn "ollama command not found"
fi

section "Disk"

available_kib="$(df -k "$HOME" | awk 'NR==2 {print $4}')"
available_gib="$(kib_to_gib "$available_kib")"
if [ "$available_gib" -ge "$MIN_DISK_GIB" ]; then
  ok "disk free: ${available_gib}Gi"
else
  fail "disk free below threshold: ${available_gib}Gi < ${MIN_DISK_GIB}Gi"
  exit 1
fi

section "Done"
ok "health check completed"
