# context-protocol.md — Context Management Reference

## Progressive Disclosure Architecture
Core SKILL.md ≤200 lines. References loaded ONLY for current phase/task.
Never load all 14+ references at once — context overflow kills quality.

Principle (Iceberg Strategy from R3 NotebookLM):
- 10-20% of rules in SKILL.md (visible tip)
- 80-90% in references, loaded on demand
- Claude searches via read/grep, not pre-loading

## Session Lifecycle

### Phase 0: Boot
1. Run session-health.sh → determine hardware class
2. Read STATE.md → current task
3. Read .local.md → user preferences (subscription, timezone)
4. Check .session_lock → if exists + process alive → warn about concurrent session
5. Write .session_lock with PID + timestamp
6. If first run (no STATE.md): graceful skip, use user's request directly
7. Detect editor from env ($TERM_PROGRAM) → skip VSCode module if not VSCode

### Phase 1: Understand
- Read relevant files, grep for patterns
- Load references ONLY for detected project type (Pattern Routing Level 2)

### Phase 2: Plan (dssd_prism here)
- Run 7 spectra self-check
- Generate Prompt-Contract for M/L tasks

### Phase 3: Execute
- Write code, run tests
- Incremental progress: after each commit → append 1-line to session_progress.md

### Phase 4: Verify
- Run tests, check health
- Fresh-perspective review for L-tasks

### Phase 5: Handoff (order matters)
1. Generate handoff document (template from handoff-template.md)
2. Update STATE.md with Now/Next/Blocked
3. Remove .session_lock (LAST — signals session fully closed)
Rationale: handoff BEFORE lock removal ensures no data loss if crash occurs mid-closeout.

## Post-Compaction Protocol (W14 fix)
After /compact or auto-compaction:
1. Load MINIMAL context: only "Now" from STATE.md
2. Skip git diff (too expensive post-compact)
3. Set compacted_mode flag → prevents re-trigger
4. Continue current task from session_progress.md

## Crash Recovery (W15 fix)
If session ends without handoff (crash, force-quit):
- Next Phase 0 checks session_progress.md as fallback
- Contains 1-line entries per commit: "timestamp | task | what was done"
- Write-ahead log pattern: progress written BEFORE work is verified

## Planning with Files (from R1 Opus, 13.6k stars)
For complex tasks, create on-disk plans:
- task_plan.md — structured plan
- findings.md — research results
- progress.md — completion tracking
Survives /clear and session restarts.

## Memory Architecture for Agents (from R3 DeepSeek)
When building agent systems:
1. Short-term: conversation buffer in Redis (TTL 30 min)
2. Working: LangGraph checkpoint in Postgres
3. Long-term: pgvector for semantic search
4. Sync: Postgres NOTIFY for cross-agent consistency
