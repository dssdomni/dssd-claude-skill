# dssd-timeline — Time-Aware Planning Reference

## Concept
Claude requests system time at session start and uses it for:
1. Per-minute planning — tasks with concrete deadlines
2. Automatic completion — tasks must close by stated time
3. Time awareness — Claude knows how much time remains and adapts scope

## Session Boot Time Detection
```bash
date '+%Y-%m-%d %H:%M:%S %Z'
```

## At Session Start
1. Run `date '+%Y-%m-%d %H:%M:%S %Z'` → record session_start_time
2. Read timezone from .local.md (default: UTC)
3. Determine deadline: user says "until 23:00" / "2 hours" / none
4. If no deadline → ask: "Есть дедлайн или работаем без ограничений?"
5. Priority: quality vs coverage (ask if L-task with tight deadline)

## MANDATORY: Minute-Level Planning for EVERY Task

**Rule: NEVER start work without a timeline.** Even S-tasks get a 1-line estimate.

### S-task planning (15 sec)
```
Task: fix typo in config.py
Timeline: ~5 min (1 file, known, no tests)
```

### M-task planning (30 sec)
```
dssd_timeline: 04:15 MSK → est. completion 04:45 MSK (30 min)

| # | Step | Est | By | Status |
|---|------|-----|----|--------|
| 1 | Read + understand | 5m | 04:20 | — |
| 2 | Implement fix | 15m | 04:35 | — |
| 3 | Test + verify | 5m | 04:40 | — |
| 4 | Commit | 5m | 04:45 | — |
```

### L-task planning (60 sec)
```
dssd_timeline: 04:00 MSK → deadline 09:00 MSK (5h, buffer 45m)

| # | Phase | Est | By | Files | Status |
|---|-------|-----|----|-------|--------|
| 1 | Audit (explore agents) | 30m | 04:30 | ~20 | — |
| 2 | Prism + plan | 15m | 04:45 | — | — |
| 3 | P0 Critical fixes | 60m | 05:45 | ~5 | — |
| 4 | Test suite run | 15m | 06:00 | — | — |
| 5 | P1 High fixes | 45m | 06:45 | ~8 | — |
| 6 | Test + verify | 15m | 07:00 | — | — |
| — | /compact checkpoint | 5m | 07:05 | — | — |
| 7 | P2 Medium fixes | 30m | 07:35 | ~5 | — |
| 8 | Full test run | 15m | 07:50 | — | — |
| 9 | Code review (agent) | 15m | 08:05 | — | — |
| 10 | Handoff + commit | 10m | 08:15 | — | — |
| Buffer | — | 45m | 09:00 | — | — |
```

### Multi-task session planning
When user gives multiple tasks, plan ALL upfront:
```
dssd_timeline: 04:00 MSK → deadline 09:00 MSK (5h, buffer 45m)

| # | Task | Size | Est | By | Status |
|---|------|------|-----|----|--------|
| 1 | Delta bot P0 fixes | M | 90m | 05:30 | — |
| 2 | git push | S | 10m | 05:40 | — |
| 3 | Fix handover script | S | 20m | 06:00 | — |
| 4 | Delta handler tests | M | 60m | 07:00 | — |
| 5 | Compass audit | L | 60m | 08:00 | — |
| 6 | Handoff + STATE.md | S | 15m | 08:15 | — |
| Buffer | — | — | 45m | 09:00 | — |

⚠️ If task 1 takes >90m → drop task 5, handoff at 08:15
```

## Time Check Rules (automatic)
- At start of each task: `date` → check deviation from plan
- If behind >15 min: warn + suggest scope reduction
- If behind >30 min: force scope reduction, close current task
- 30 min before deadline: enter closeout mode (verify + handoff)
- 15 min before deadline: STOP new tasks, only commit + handoff

## Scope Reduction Strategy (when time runs out)
1. First drop: code review (can do next session)
2. Then reduce: implementation phases (do Phase 1, Phase 2 in handoff)
3. Last resort: commit what exists + full handoff with continuation plan
4. NEVER drop: handoff and commit (uncommitted work = risk of loss)

## Time Estimation System

**CRITICAL: These estimates are calibrated for Claude with tools, NOT for human developers.**
Calibrated on 2026-03-23 session data (plan 197м vs actual 31м → 6.4× overestimate fixed).

### Base Estimates (Claude-calibrated)

| Task Type | S | M | L | Notes |
|-----------|---|---|---|-------|
| Research (Explore agent) | 2м | 8м | 20м | Agent spawn + wait + parse |
| Code already explored | **0.5м** | **2м** | **8м** | Just Edit → verify |
| Code NOT yet explored | 2м | 5м | 15м | Read → understand → Edit |
| Write new test file | 2м | 5м | 12м | Mock setup + assertions |
| Test run (per block) | 1м | 1м | 2м | pytest once per batch, not per fix |
| Commit + push (per block) | 1м | 2м | 2м | Including pre-push hooks |
| Planning / prism | 1м | 2м | 3м | Mental, parallel with other work |

### ADDITIVE Formula (replaces old multiplicative)

```
block_time = Σ(per_task_base) + test_run + commit_push

per_task_base = base_time(size, explored?)
             + extra_files × 0.3м        (each additional file beyond first)
             + debug_cycles × 2м          (only if test fails, need iteration)
```

**No compounding multipliers.** Factors ADD, not multiply. This prevents the exponential blowup
that turned 3-minute tasks into 60-minute estimates.

### Context Adjustments (additive, not multiplicative)

| Factor | Adjustment |
|--------|-----------|
| Code explored in this session (Explore agent ran) | base × 0.3 (70% discount) |
| First time seeing this code | base × 1.0 (no discount) |
| External API call needed in the fix | +2м per API |
| Agent spawn needed (subagent) | +3м per agent (legacy), +2м (standard) |
| Design decision needed (not just coding) | +5м |
| Mechanical/repetitive (e.g., add decorator to N functions) | base + N × 0.2м |

### HW Impact (realistic, measured)

| Operation | legacy (≤8GB) | standard (8-16GB) | power (16GB+) |
|-----------|--------------|-------------------|---------------|
| Read / Edit / Bash | **same** | same | same |
| pytest run | +15% | baseline | -10% |
| Agent spawn | +40% | baseline | -20% |
| git push (pre-push) | +20% | baseline | baseline |

**Rule:** HW adjustment applies ONLY to Agent spawns and pytest. Not to direct tool calls.

### Example Calculations (calibrated 2026-03-23)

**S-task: fix 1-line bug in explored file**
= 0.5м (code explored) + 0м (1 file) + 0м (no debug)
= **0.5м** (actual: 0.5м ✓)

**M-task: add decorator to 13 functions in explored file**
= 2м (M, explored) + 13 × 0.2м (mechanical repeat)
= **4.6м** (actual: 3м, ratio 1.5× ✓)

**M-task: refactor OddsPapi (10 lines, 1 debug cycle, explored)**
= 2м (M, explored) + 1 × 2м (debug cycle)
= **4м** (actual: 5м, ratio 0.8× ✓)

**Block: 6 S/M fixes (all explored) + 1 test run + 1 push**
= (0.5 + 2 + 0.5 + 3 + 0.5 + 1) + 2м (test batch) + 2м (push)
= **11.5м** (actual: 7-12м range ✓)

**L-task: full ecosystem audit (3 Explore agents + planning)**
= 3 × 8м (agents, parallel but sequential result parsing) + 3м (prism) + 2м (plan write)
= **29м** (actual: varies 20-40м depending on codebase size)

### Calibration History

Track predicted vs actual. Adjust base times if consistently off by >50%.

| Date | Session | Predicted | Actual | Ratio | Action |
|------|---------|-----------|--------|-------|--------|
| 2026-03-23 morning | 35-point fix plan | 197м (old system) | 31м | 6.4× over | Replaced multiplicative → additive |
| 2026-03-23 morning | Re-estimated with new system | 38м | 31м | 1.2× over | Acceptable |
| 2026-03-23 afternoon | 35-point fixes Block A-D | 35м (plan) | 25м | 0.71× under | Skipped 2 LOW items → ~33м if included |
| 2026-03-23 afternoon | 18 deferred items | 35м | 25м | 0.71× under | Consistent with above |
| 2026-03-23 night | 9-service audit | 235м (old system!) | 62м | 3.8× over | Old multiplicative formula |

### Auto-Split Rule
If estimated_time > available_time × 0.85:
1. Split into phases that fit
2. Each phase = independently valuable deliverable
3. Last phase = handoff with continuation plan

### Tracking Accuracy (MANDATORY at session end)

At session end, add ONE row to the calibration table above:
```
| date | session description | predicted | actual | ratio | note |
```

Source for "actual": `date` command at session start and end (from git log timestamps).

**Adjustment rules:**
- If 3+ rows show ratio >1.5× consistently → reduce base times by 20%
- If 3+ rows show ratio <0.7× consistently → increase base times by 20%
- Current trend (2026-03-23): slight underestimate (0.71×) — watch for next 2 sessions

## Deadline Types (W7 fix)
- **Hard deadline**: "I must stop at 23:00" → forced closeout
- **Soft deadline**: "I'd like to finish by 23:00" → reminder only, not forced
Configure in .local.md: `deadline_type: hard|soft`

## Integration with Anti-Rationalization
If Claude works past deadline without handoff → block
If time pressure + anti-rationalization conflict → explicit message with 3 options:
1. Partial + handoff
2. Skip verify
3. Defer entire task

## Buffer Rule
Always reserve 15% of total time as buffer. If 2 hours → 18 min buffer.
Buffer is for unexpected issues, NOT for extra features.

## Configuration in .local.md
```yaml
timezone: Europe/Moscow
default_session_hours: 3
buffer_pct: 15
closeout_warning_min: 30
hard_stop_warning_min: 15
deadline_type: soft
```
