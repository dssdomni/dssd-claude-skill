# Process Compliance — 7 Critical Checks

_Quick self-audit. Score after each session. Target: 7/7._

## The 7 Checks

| # | Check | What to verify | Auto? |
|---|-------|---------------|-------|
| 1 | **Boot: hw + config + trust** | session-health.sh ran, .local.md profile + trust_mode used | Partial (hook reads config) |
| 2 | **Boot: context** | STATE.md read, user level detected | No |
| 3 | **Prism before task** | 7 Qs with labels (table for M/L, mental for S) | No |
| 4 | **Progress logged** | session_progress has 1 line per completed task | No |
| 5 | **Tests run** | Pass/fail reported, or "no test suite" noted | No |
| 6 | **Trust mode applied** | Ask/Auto decisions match current trust level (T1-T5) | No |
| 7 | **Handoff at end** | handover_latest.md updated, STATE.md current | No |

## Scoring

| Score | Verdict |
|-------|---------|
| 7/7 | Excellent — protocol fully followed |
| 5-6/7 | Good — check which one slipped |
| 3-4/7 | Needs work — pattern? Always same check missed? |
| <3/7 | Protocol not working — simplify or automate more |

## Common Misses

| Missed check | Fix |
|-------------|-----|
| #1 skipped | SessionStart hook now handles .local.md auto. Run health manually. |
| #3 skipped for S-tasks | OK — mental prism for S. Only output table for M/L. |
| #4 forgotten | After each commit: one line to progress. Build the habit. |
| #7 skipped | Context >50%? Do handoff NOW, not "after one more task." |

## NOT in this checklist (moved to SKILL.md sections)

These are important but tracked by their own sections, not double-counted here:
- Model routing correctness → routing-matrix.md
- Communication style → communication-style.md
- Time estimates accuracy → dssd-timeline.md
- Skill-reviewer invocation for L-tasks → SKILL.md "After Every Task"
