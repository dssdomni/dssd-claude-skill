# Session Handoff Template

## Format (fill before session end)

### Session Summary
- **Date/Time:** [auto from `date`]
- **Duration:** [start → end]
- **Task:** [what was being worked on]
- **Status:** completed | partial | blocked

### What Was Done
- [1-line per completed item]

### What Remains
- [1-line per remaining item, ordered by priority]

### Key Decisions Made
- [decision]: [why] (if any architectural decisions)

### Files Modified
- [file path]: [what changed]

### Tests Status
- [X passed, Y failed, Z skipped]

### Blockers (if any)
- [what blocks progress]: [what's needed to unblock]

### Context for Next Session
- [critical context that would be lost without this note]
- [any gotchas or traps the next Claude should know]

### How to Continue
1. Read this handoff
2. Read STATE.md
3. [specific first step for next session]

## Rules
1. NEVER skip handoff — uncommitted work = risk of loss
2. Write handoff BEFORE removing .session_lock
3. Save to: dssd_core/dssd_ledger/handover_latest.md
4. Archive previous to: handover_archive/YYYY-MM-DD_HHMM.md
5. Update STATE.md with current status
