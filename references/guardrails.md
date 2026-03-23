# dssd_claude_skill — Guardrails Reference

Anti-patterns from real audit of 200+ development files (89 problems found),
plus security and quality patterns from external research.

---

## 15 Anti-Patterns (quick-reference)

Top triggers mapped to prism questions — full details in `audit-patterns.md`:

| Prism Q | Anti-Patterns caught |
|---------|---------------------|
| Q1 | Architecture Without Data (#2) |
| Q2 | Cherry-picking Easy Tasks (#13) |
| Q3 | Document-as-Work (#3) |
| Q4 | Race Conditions (#11), Wrong Service Deployed (#14) |
| Q5 | Stub-as-Integration (#10) |
| Q6 | Revenue Avoidance (#8) |
| Q7 | Inflated Readiness (#4) |
| Always | Idle Loop (#1), Context Loss (#6), Analysis Paralysis (#7), Scope Creep (#5), Bash/Python Conflicts (#9), Silent Exception Swallowing (#12), Perfectionism Blocking Launch (#15) |

Full detection/prevention table: `references/audit-patterns.md`

---

## Security Patterns

### Secret Management
- NEVER hardcode secrets in code, logs, terminal output, or git
- Use .env + .env.example (placeholders only in example)
- Gitleaks pre-commit hook: blocks commits with leaked tokens
- Deny list in settings.json: block reading .env, credentials files

### ToxicSkills Warning (from R1 Opus research)
- 36% of third-party skills contain prompt injection vulnerabilities
- ALWAYS review SKILL.md files before installing
- Prefer .md.txt over .md for skill distribution (prevents rendered injection)

### OWASP Agentic AI 2026
- Prompt injection: validate all external inputs
- Tool abuse: allowlist commands, never allow rm -rf or DROP
- Data exfiltration: deny list for sensitive file patterns

---

## Quality Patterns

### TDD Guard (hook-based)
- PreToolUse hook: if editing implementation file, check test exists
- PostToolUse hook: after edit, run related tests
- Block commit if test coverage drops

### Code Verification Loop
- Max 5 auto-fix attempts before escalation to user
- After fix: re-run tests, verify no new failures introduced

### E2E Smoke Test (MANDATORY after local launch)
- After launching any service locally: verify it ACTUALLY WORKS, not just that PID exists
- Telegram bot: send /start in Telegram, confirm response received
- Web app: curl http://localhost:PORT, confirm 200 OK
- API: send test request, confirm valid response
- **PID running ≠ service working.** Process can start and crash silently, hang on DB connect, or miss env vars.
- If E2E fails after tests pass: the bug is in config/env/infra, not in code

### WAT Framework (from R2 NotebookLM)
- Deploy Workflows and Tools, NOT the Agent itself
- Agent builds and tests deterministic scripts locally
- Production code must be 100% predictable (no LLM in runtime path)

### Spec-Driven Development (from R3 Gemini)
- For features: write spec.md BEFORE code
- Spec includes: goal, constraints, acceptance criteria, failure criteria
- Prevents hallucination loops and scope creep

---

## Trigger Conditions

These patterns trigger automatic prism checks:

| Trigger | Action |
|---------|--------|
| Keyword "deploy" | Verify target service and environment |
| File ends in .md | Check Q3: is this doc-as-work? |
| `async def` with shared state | Flag potential race condition |
| `except:` or `except Exception: pass` | Block — require explicit logging |
| Session >10 min, 0 files written | Idle loop — stop and report |
| Score ≥9/10 claimed | Require untested path list |

---

## dssd-Specific Rules

- All bots on aiogram — no mixing frameworks
- Gemini 2.5 Flash primary, DeepSeek fallback
- Railway deploy: human-only (DELEGATION.md)
- DB migrations: human-only
- Pricing changes: human-only
- Max 1 overhead commit per 2 hours
- Every 2 hours: check `df -h` + MSK time

---

_Source: audit of 200+ files (2026-03-22), 89 problems, plus R1/R2/R3 external research._
