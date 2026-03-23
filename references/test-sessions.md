# 3 Real-Session Test Plan

_Run each session in a NEW chat on a REAL task (not meta-improvement of the skill itself)._

## Meta-Tests Completed (skill-on-skill, not counted toward 3)
- Test 1 (2026-03-23): 4 meta-tasks, compliance 11/21 → found 4 missing Phase 0 steps
- Test 2 (2026-03-23): hooks + compliance, compliance 18/21 → SessionStart hook created
- Test 3 (2026-03-23): timeline + idea gen + after-task, compliance 19/21
- Test 4 (2026-03-23): prism format + hooks + compliance simplification

## Real Tests Needed (NEW chat, REAL code tasks)

---

## Session 1: S-task (Code Fix)
**Task:** "Fix generate_handover.sh — script is broken, outputs 'Error: Reached max turns (3)'"
**Expected skill behavior:**
- Phase 0 boot: session-health.sh + STATE.md + .local.md + session_lock
- Prism: S-task (score 0-2), 15 sec, no written prism output
- Routing: Sonnet for implementation (max_200 profile)
- Action: read script, find bug, fix, test
- After: session_progress.md updated
- Compliance target: 15/21+

**What to check:**
- [ ] Boot hook fired (session_lock exists)
- [ ] STATE.md was read
- [ ] .local.md was read (max_200 profile mentioned)
- [ ] Bug found and fixed in code
- [ ] Script tested after fix
- [ ] session_progress updated
- [ ] Handoff generated at end

---

## Session 2: M-task (Feature)
**Task:** "Add a /status command to dssd_claude_skill that shows current session state: hw_class, profile, user level, loaded references, time elapsed"
**Expected skill behavior:**
- Phase 0 full boot
- Prism: M-task (score 3-5), 30 sec, brief prism table
- Prompt-Contract: Definition of Done before coding
- Routing: may need pattern-routing.md (plugin/command development)
- Action: create slash command or skill command
- After: session_progress updated, tests if applicable
- Compliance target: 17/21+

**What to check:**
- [ ] Boot complete (all 7 steps)
- [ ] Prism answered in table
- [ ] Prompt-Contract generated
- [ ] Command works when invoked
- [ ] Communication style: lead level (code + tradeoffs)
- [ ] session_progress updated
- [ ] Handoff generated

---

## Session 3: L-task (Architecture/Deploy)
**Task:** "Prepare delta_bot for Railway deploy: verify env vars, create deploy checklist, validate Dockerfile, check health endpoint"
**Expected skill behavior:**
- Phase 0 full boot
- Prism: L-task (score 6-8), 60 sec, structured prism with evidence
- Load: infra-patterns.md (deploy), domain-knowledge.md (Telegram)
- Routing: Opus for architecture analysis, Sonnet for file checks
- Action: multi-step analysis across files
- After: skill-reviewer invoked (L-task), session_progress updated
- Compliance target: 19/21+

**What to check:**
- [ ] Boot complete
- [ ] Prism L-task format (evidence with files)
- [ ] infra-patterns.md loaded (deploy decision tree referenced)
- [ ] Production readiness checklist used (10 items from infra-patterns.md)
- [ ] skill-reviewer agent invoked
- [ ] Communication: lead level
- [ ] Handoff with deploy status

---

## Scoring After Each Session

Read `references/process-compliance.md` and score:

| Area | Max | Session 1 | Session 2 | Session 3 |
|------|-----|-----------|-----------|-----------|
| Phase 0 Boot | 7 | /7 | /7 | /7 |
| Prism | 7 | /7 | /7 | /7 |
| After Task | 3 | /3 | /3 | /3 |
| Session End | 4 | /4 | /4 | /4 |
| **Total** | **21** | /21 | /21 | /21 |

**Pass criteria:** Average >= 17/21 (81%) across 3 sessions.
**Current baseline (from test 1):** ~11/21 (52%) — 4 of 7 Phase 0 steps missed.

## When to Run

These sessions should be run in the **first 3 real work sessions** after skill creation.
Don't create artificial test sessions — use real tasks from STATE.md Next.
The tasks above are suggestions based on current STATE.md queue.
