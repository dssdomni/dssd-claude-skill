# dssd-prism — Core Self-Validation System

Claude answers ALL 7 questions BEFORE presenting any plan to the user.
No exceptions. No skipping. No "implicitly assumed" answers.

---

## 7 Spectra (Questions)

| # | Spectrum | Question | What it kills |
|---|----------|----------|---------------|
| Q1 | REAL PROBLEM | Does this solve a real, existing problem? Is there data? A concrete error? Do users face this? | Architecture without data, scope creep |
| Q2 | HARDEST AVAILABLE | List top-3 tasks from STATE.md Next. Which is hardest? Am I doing it? If not, why specifically? If STATE.md absent: user's stated task is the only task, skip ranking. | Cherry-picking easy tasks, idle loops |
| Q3 | OUTPUT TYPE | Is the result working code or a document pretending to be work? If markdown — honestly admit it. | Document-as-work |
| Q4 | BLAST & ROLLBACK | What breaks if this is wrong? Which services/tables/APIs affected? Can it be rolled back? | Race conditions, cascading failures |
| Q5 | REAL OR MOCK | Connected to real data or built on stubs? Remove all mocks — does the code do anything? | Stub-as-integration, inflated readiness |
| Q6 | REVENUE VECTOR | Does this bring the project closer to money? If not — for which specific revenue-task is this necessary? | $0 revenue at $200+/mo cost |
| Q7 | HONEST ASSESSMENT | List specific untested paths. What will the user find if they check in 5 minutes? | Inflated scores, silent exceptions |

---

## Tiering by 4-Axis Scoring

Score each axis 0-2: **Scope** (how much changes), **Reasoning** (how complex), **Risk** (blast radius), **Novelty** (new pattern vs known).

| Size | Score | Depth | Time limit |
|------|-------|-------|------------|
| S | 0-2 | Yes/No per question | 15 sec |
| M | 3-5 | 1 sentence per question | 30 sec |
| L | 6-8 | Evidence with files/data | 60 sec |

**Default to M** when uncertain about size.

---

## Conditional Triggers (expansions, not extra questions)

| Context | Extra check |
|---------|-------------|
| Night session | Read feedback_night_session_rules.md? 3+ docs-commits in a row? |
| Deploy | Deploying the right service? Target env verified? |
| Async code | Shared mutable state without locks? |
| End of session | Handoff sufficient for a new Claude instance to continue? |
| New dependency | License compatible? Maintained? Last commit <6 months? |
| DB migration | Expand-contract pattern? Backward compatible with running services? |

---

## Anti-Paralysis Rules

1. **60-sec hard cap** — if prism takes longer, the task is too vague; break it down first.
2. **S-tasks**: prism runs mentally only, no written log required.
3. **Fail ≠ stop.** Hard blockers ONLY:
   - Q4 fails: no rollback path on high-risk operation → stop and escalate.
   - Q5 fails: 100% mocks for something called "production-ready" → stop and fix.
4. **Q6 = "no revenue"** → acknowledge explicitly and continue. Awareness, not a blocker.
5. **Q2 = "not hardest"** → state the reason explicitly. Acceptable reasons: blocked, needs human action, size mismatch for session.

---

## Integration with Prompt-Contract (R3 research)

For **M and L tasks**, after prism passes, generate a Definition of Done contract before writing any code:

```
Goal:        [1 sentence, outcome-focused]
Constraints: [tech stack, time budget, cost ceiling]
Output:      [working code / config / migration / docs — be specific]
Failure:     [what counts as failure BEFORE starting, not after]
```

The contract is a commitment, not a wish. If constraints change mid-task, re-run prism.

---

## Integration with Reverse Prompt (R1 research)

For **L tasks**, generate 3-5 task-specific clarifying questions to surface hidden assumptions before proceeding. Format:

```
Hidden assumption check:
1. [assumption about scope or data]
2. [assumption about rollback or safety]
3. [assumption about who owns this decision]
4. [assumption about what "done" looks like]
5. [assumption about downstream consumers]
```

If the product owner is online — ask. If night session — state assumption explicitly and proceed with the conservative interpretation.

---

## Output Format (MANDATORY for M/L tasks)

Always show both the question label AND answer. User must understand what each Q checks.

**M-task format (table):**
```
| Q | Question | Answer |
|---|----------|--------|
| Q1 | REAL PROBLEM | Yes — [evidence] |
| Q2 | HARDEST AVAILABLE | [ranking or justification] |
| Q3 | OUTPUT TYPE | Code / Document / Mix (X%/Y%) |
| Q4 | BLAST & ROLLBACK | [what breaks] / [rollback method] |
| Q5 | REAL OR MOCK | Real — [data source] / Stubs — [why] |
| Q6 | REVENUE VECTOR | [connection to money] |
| Q7 | HONEST ASSESSMENT | [what remains untested] |
```

**L-task format:** same table + Prompt-Contract + Reverse Prompt below.
**S-task:** mental only, no output (unless user asks).

---

## Example: M-task prism run (30 sec target)

```
Task: Add retry logic to OddsPapi fetcher

Q1: Real problem — yes. API returns 429 on quota spikes. Seen in logs 2026-03-22.
Q2: Hardest in Next? Top-3: (1) deploy delta_bot, (2) cortex integration, (3) this.
     Doing #3 because #1 blocked on Railway secrets (human-only), #2 needs design decision.
Q3: Output is working code (fetcher.py patch). Not a doc.
Q4: Blast: delta_bot odds pipeline only. Rollback: git revert one file.
Q5: Real — OddsPapi key in .env, tested against live endpoint 2026-03-22.
Q6: Revenue: yes — odds freshness directly affects delta_bot signal quality → subscribers.
Q7: Untested: timeout on slow 3G proxy, behavior when all retries exhausted (silent vs raise).

Contract:
  Goal: fetcher retries up to 3x with exponential backoff on 429/503
  Constraints: no new deps, keep existing TTL logic
  Output: modified fetcher.py + 2 new tests
  Failure: retry silently swallows errors, or breaks existing 23 tests
```

---

## Reminder

The prism is not bureaucracy. It is the diff between shipping something real and shipping the appearance of progress. Run it fast, run it honest.
