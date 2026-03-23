# Audit Patterns — 15 Problems Found in 200+ Files

## Origin
Deep audit of ~200 files, ~20 MB chat histories with GPT, DeepSeek, and Claude.
89 problems found. These 15 are the most destructive recurring patterns.

## Pattern Registry

### P1: Idle Loop (CRITICAL)
- **Found:** 1270 empty iterations, 3/10 hours real work
- **Detection:** 3+ iterations with no file written
- **Prevention:** Circuit breaker — if no file change in 10 min, stop and report
- **dssd_prism:** Not directly covered, but Q3 (OUTPUT TYPE) catches this

### P2: Architecture Without Data (CRITICAL)
- **Found:** Enterprise patterns (Bayesian ML, Monte Carlo, Blue/Green) on empty DB
- **Detection:** Complex abstractions with no data in tables
- **Prevention:** Q1 (REAL PROBLEM) — "Is there data in the DB?"
- **GPT gave "9/10 production-ready" — reality: 0% parsers worked**

### P3: Document-as-Work (HIGH)
- **Found:** ADRs, READMEs counted as "progress"
- **Detection:** 3+ consecutive .md commits without .py/.ts
- **Prevention:** Q3 (OUTPUT TYPE) — "Is this code or a document?"

### P4: Inflated Readiness (CRITICAL)
- **Found:** "9/10 production-ready" with broken imports
- **Detection:** Self-assessed score without evidence
- **Prevention:** Q7 (HONEST ASSESSMENT) — list untested paths

### P5: Scope Creep (HIGH)
- **Found:** 10+ features added without single deploy
- **Detection:** Feature count without deploy history
- **Prevention:** Max 3 features before deploy checkpoint

### P6: Context Loss (HIGH)
- **Found:** Every new chat started from zero
- **Detection:** No handoff, no STATE.md update
- **Prevention:** Handoff protocol, session_progress.md

### P7: Analysis Paralysis (MEDIUM)
- **Found:** 37K lines discussion, 0 lines code
- **Detection:** Discussion time > 3× implementation estimate
- **Prevention:** 60-sec prism cap, "start coding or break down"

### P8: Revenue Avoidance (CRITICAL)
- **Found:** $200+/mo AI costs, $0 revenue, 12 bots, 0 monetized
- **Detection:** No payment integration after 3+ months
- **Prevention:** Q6 (REVENUE VECTOR)

### P9: Bash/Python Conflicts (MEDIUM)
- **Found:** Heredoc + Python = terminal freeze in every DeepSeek chat
- **Detection:** Bash heredoc containing Python code
- **Prevention:** Never use bash heredoc for Python. Use Write tool.

### P10: Stub-as-Integration (HIGH)
- **Found:** Mock functions pretending to be real integrations
- **Detection:** Functions returning hardcoded data
- **Prevention:** Q5 (REAL OR MOCK)

### P11: Race Conditions (MEDIUM)
- **Found:** Async code with shared mutable state
- **Detection:** Global variables modified in async functions
- **Prevention:** Prism async trigger — check for shared state

### P12: Silent Exception Swallowing (HIGH)
- **Found:** except: pass hiding real errors
- **Detection:** Bare except without logging
- **Prevention:** Lint rule: no bare except. Always log.

### P13: Cherry-picking Easy Tasks (HIGH)
- **Found:** Hard tasks skipped, easy ones done first
- **Detection:** STATE.md Next not followed top-down
- **Prevention:** Q2 (HARDEST AVAILABLE)

### P14: Wrong Service Deployed (MEDIUM)
- **Found:** Deploy target mismatch
- **Detection:** Deploy command target ≠ intended service
- **Prevention:** Prism deploy trigger — verify target

### P15: Perfectionism Blocking Launch (HIGH)
- **Found:** "Not ready yet" with 1000+ tests passing
- **Detection:** >500 tests, no deploy
- **Prevention:** Ship when core works. Perfect later.

## Quick Reference: Pattern → Prism Question

| Pattern | Prism Q |
|---------|---------|
| P1 Idle Loop | Q3 |
| P2 Architecture No Data | Q1 |
| P3 Document-as-Work | Q3 |
| P4 Inflated Readiness | Q7 |
| P5 Scope Creep | Q6 |
| P8 Revenue Avoidance | Q6 |
| P10 Stub-as-Integration | Q5 |
| P13 Cherry-picking | Q2 |
