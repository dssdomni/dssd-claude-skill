# Cleanup Patterns — Disk Management Reference

## Session Phase 0: Auto-Cleanup

```
IF disk_free < 2GB:
  1. Delete: __pycache__/, .pytest_cache/, *.pyc (SAFE, auto)
  2. Report: "Cleaned X MB, now Y GB free"

IF disk_free < 1GB:
  3. + Suggest pip cache purge (USER CONFIRMS — never auto)
  4. + Report top-5 largest dirs in project
  5. + Suggest .ai_agents/ sandbox cleanup (if not active)
```

## Safety Rules (NEVER touch)
- `.git/`, `.ssh/`, `.gnupg/`, `.env`, shell configs (.bashrc, .zshrc)
- `.dssd_cleaner/` quarantine directory
- Git-tracked files (check with `git ls-files`)
- Files open by running process (check with `lsof` on macOS/Linux)
- System paths: /System, /usr, /bin, /sbin, /Library/Apple
- macOS SIP-protected apps
- `.worktrees/` — NEVER auto-delete. Only suggest with command for user confirmation
- `pip cache` — user confirmation only, never auto (breaks offline dev)

## Safe Auto-Clean Targets
| Target | Size savings | Risk | Auto? |
|--------|-------------|------|-------|
| `__pycache__/` | 10-100 MB | None | YES |
| `.pytest_cache/` | 1-10 MB | None | YES |
| `*.pyc` files | 5-50 MB | None | YES |
| `.mypy_cache/` | 10-50 MB | None | YES |
| `node_modules/.cache/` | 50-500 MB | None | YES |
| `.next/cache/` | 50-200 MB | Rebuild needed | YES with warning |
| `pip cache` | 100-500 MB | Offline dev breaks | NO — user confirms |
| `.worktrees/` | Varies | Active work lost | NO — user confirms after `git worktree list` |
| Docker dangling images | 1-10 GB | None | NO — user confirms |

## Periodic Check
- Every 2 hours (matches CLAUDE.md df -h requirement)
- Silent unless disk < 3GB
- Always report: current free space, largest cleanup opportunity

## Cleanup Commands (reference)
```bash
# Safe auto-clean
find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null
find . -type d -name ".pytest_cache" -exec rm -rf {} + 2>/dev/null
find . -name "*.pyc" -delete 2>/dev/null
find . -type d -name ".mypy_cache" -exec rm -rf {} + 2>/dev/null

# User-confirmed
pip cache purge
docker image prune -f
# Show worktrees before suggesting removal:
git worktree list
```

## Integration with session-health.sh
session-health.sh outputs `disk_alert=CRITICAL|WARNING|OK`
- CRITICAL (<1GB): auto-clean + suggest pip/docker
- WARNING (<3GB): auto-clean only
- OK (≥3GB): silent
