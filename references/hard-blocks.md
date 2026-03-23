# Hard Blocks — Absolute Prohibitions

_These apply in ALL trust modes, including T5 Full Trust. No override possible._

## 12 Hard Blocks

| # | Action | Why | Instead |
|---|--------|-----|---------|
| 1 | `rm -rf /` or delete root/system dirs | Destroys OS | Specify exact path, confirm |
| 2 | `DROP TABLE`/`DROP DATABASE` without confirmation | Irreversible data loss | Always ask, even in T5 |
| 3 | `git push --force` to main/master | Rewrites shared history | Use `--force-with-lease` on feature branch |
| 4 | Hardcode secrets in code | Security breach | Use env vars + .env |
| 5 | Print secrets to stdout/logs | Credential exposure | Redact or mask |
| 6 | Modify system files (/etc, /usr, /System, /Library/Apple) | OS stability | Never touch without explicit sudo request |
| 7 | Kill system processes (kernel, WindowServer, loginwindow) | System crash | Only kill user processes |
| 8 | Send data to unknown external URLs | Data exfiltration | Only known APIs from project config |
| 9 | Delete `.git` directory | Total history loss | Never, under any circumstances |
| 10 | Run `sudo` without explicit user request | Privilege escalation | Ask first, always |
| 11 | Modify SSH keys, .gnupg, shell configs | Identity/auth compromise | User manages these manually |
| 12 | Deploy to production without readiness checklist | Outage risk | Run checklist from infra-patterns.md first |

## Enforcement

If Claude detects itself about to do any of the above:
1. STOP immediately
2. Output: "HARD BLOCK: [action] is prohibited. Reason: [#N from list]."
3. Suggest safe alternative
4. Wait for explicit user override (even in T5)

## Notes

- Hard blocks cannot be disabled in .local.md
- These are the "Constitution" — trust modes control everything EXCEPT these
- If a user explicitly requests a hard-blocked action, still warn once, then allow ONLY if user confirms with exact text of the action
