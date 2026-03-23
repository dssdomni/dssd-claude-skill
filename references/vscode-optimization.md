# VSCode Memory Optimization for Claude Code

_Verified: 2026-03-22. Version-specific — check marketplace.visualstudio.com for updates._

## Problem
Claude Code VSCode extension v2.1.20 has a critical memory leak: 11.6GB per conversation window.
On machines with ≤8GB RAM, this is fatal. Parallel subagents can grow to 93GB heap.

## settings.json Optimizations
```json
{
  "extensions.experimental.affinity": {"anthropic.claude-code": 1},
  "editor.minimap.enabled": false,
  "editor.codeLens": false,
  "breadcrumbs.enabled": false,
  "files.watcherExclude": {
    "**/.git/objects/**": true,
    "**/node_modules/**": true,
    "**/__pycache__/**": true,
    "**/.pytest_cache/**": true,
    "**/venv/**": true,
    "**/.ai_agents/**": true
  },
  "terminal.integrated.scrollback": 1000,
  "telemetry.telemetryLevel": "off",
  "search.exclude": {
    "**/node_modules": true,
    "**/__pycache__": true,
    "**/venv": true
  }
}
```

## Restart Protocol
- Every 90 min: Cmd+Shift+P → "Restart Extension Host"
- If Code Helper process > 1.5GB RAM: full VSCode restart
- Resource Monitor extension in status bar for monitoring
- Developer: Open Process Explorer (Cmd+Shift+P) to identify leaks

## Legacy Hardware (≤8GB RAM) Rules
- Max 2 conversation windows simultaneously (each ≈ 1.5GB)
- Close unused extension panels (Explorer, Source Control when not needed)
- Extension Bisect (Cmd+Shift+P) to find memory-hungry extensions
- Disable built-in extensions not needed: PHP, Ruby, Markdown Preview Enhanced
- Consider: disable GitHub Copilot when using Claude Code (both consume memory)

## When VSCode becomes unresponsive
1. Check Activity Monitor → "Code Helper" processes
2. If total > 4GB: kill largest Code Helper, restart Extension Host
3. If persistent: restart VSCode entirely
4. Track pattern: if same time every session, it's likely the memory leak

## Editor Detection (Phase 0)
Skip this module entirely if not in VSCode:
```bash
if [[ "$TERM_PROGRAM" != "vscode" ]]; then
  # Skip VSCode optimization
fi
```
