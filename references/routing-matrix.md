# dssd_claude_skill — Model Routing Matrix

Single source of truth for model selection and subscription profiles.
Referenced by CLAUDE.md → all sessions use this file.

---

## Subscription Profiles

Principle: you paid for Opus — USE Opus. Every unused limit = wasted money.

_Note: percentages are TARGET guidelines, not hard quotas. Actual usage depends on task mix and session length. Adjust based on real throttling experience._

| Profile | Opus | Sonnet | Haiku | Max agents | Philosophy |
|---------|------|--------|-------|------------|-----------|
| **max_200** | 40% | 50% | 10% | 3 | Opus for planning, architecture, review, complex debug. Sonnet for implementation, tests. Haiku for git/explore. Reality: ~3-5h Opus/week at active pace. |
| **max_200_conserve** | 20% | 60% | 20% | 2 | Opus only for reasoning-heavy tasks. Sonnet = workhorse. Haiku for routine. |
| **pro_20** | 10% | 55% | 35% | 2 | Opus rare (architecture only). Sonnet = main. Haiku for routine. |
| **free** | — | 40% | 60% | 1 | Sonnet for code. Haiku for everything else. |
| **emergency** | — | 20% | 80% | 1 | Critical operations only. |

---

## Task-to-Model Routing

| Task | max_200 | max_200_conserve | pro_20 | free |
|------|---------|------------------|--------|------|
| dssd_prism (self-check) | Opus | Opus | Sonnet | Haiku |
| Planning (Plan agent) | Opus | Opus | Opus | Sonnet |
| Implementation (coding) | Opus | Sonnet | Sonnet | Sonnet |
| Debugging (root cause) | Opus | Opus | Sonnet | Sonnet |
| Code Review (agent) | Opus | Opus | Sonnet | skip |
| Security audit | Opus | Opus | skip | skip |
| Explore agents (search) | Sonnet | Sonnet | Haiku | Haiku |
| TDD (write tests) | Sonnet | Sonnet | Sonnet | Haiku |
| Anti-rationalization | Sonnet | Sonnet | skip | skip |
| Handoff generation | Sonnet | Sonnet | Haiku | Haiku |
| Git operations | Sonnet | Sonnet | Haiku | Haiku |

---

## Auto-Switch Rules (Reactive-Only — no usage API exists)

| Condition | Action | Why |
|-----------|--------|-----|
| HTTP 429 (rate limit) | Opus tasks → Sonnet until recovery | Don't wait, switch and work |
| 3× 429 in 10 min | any → emergency | Subscription at limit |
| 429 cleared | emergency/conserve → previous profile | Limits restored |
| Subscription expired | any → free | Graceful degradation |
| Manual override in .local.md | Forced profile | User decides |

---

## Token Economy Rules

1. New thread for each task — don't accumulate context (20th message = 20× cost of first)
2. /compact at 50-60% — don't wait for auto-compaction at 80%
3. Don't load files into long threads — each file re-read every turn
4. MAX_THINKING_TOKENS=8000 for routine tasks
5. Thinking tokens = output rate, but stripped on multi-turn (free in subsequent turns)

---

## Self-Healing Fallback Chains (from R3 research)

When a model fails or confidence is low:

### Cost-First Escalation (default)

1. Primary: Haiku (fast, cheap) → if confidence < 0.7 or error
2. Secondary: Sonnet (balanced) → if still fails
3. Tertiary: Opus (most capable) → if high complexity
4. Human-in-the-loop: after 3 failures, escalate to user

### Quality Escalation (when confidence low): Sonnet → Opus → human

---

## Stochastic Multi-Agent Consensus (for L-tasks)

When task is architectural (L, score 6-8):

- Launch 3-5 agents with same prompt but different temperatures
- Aggregate responses, filter hallucinations
- Use independent resolver agent to pick best approach

---

## Complexity Scoring (4-axis, 0-8)

Used to determine task tier (S/M/L) before routing.

| Axis | 0 | 1 | 2 |
|------|---|---|---|
| **Scope** | 1 file | 2-5 files | 6+ files / cross-service |
| **Reasoning** | mechanical | moderate logic | deep analysis / novel |
| **Risk** | reversible | partially reversible | irreversible / prod |
| **Novelty** | seen before | variation | first time / research |

- **0-2 = S (small)** → Haiku primary
- **3-5 = M (medium)** → Sonnet primary
- **6-8 = L (large)** → Opus primary, multi-agent recommended

---

## Active Profile Detection

Check in this order:

1. `~/.claude/dssd_claude_skill.local.md` — manual override (highest priority)
2. `dssd_core/dssd_ledger/handover_latest.md` → field `active_profile:`
3. `STATE.md` → field `subscription_profile:`
4. Default fallback: **pro_20**

---

## Agent Tool: Model Specification

When delegating via Agent tool, always specify model explicitly:

```
# max_200 profile
Agent(model="claude-opus-4-5", ...)    # planning, arch, review, debug
Agent(model="claude-sonnet-4-5", ...)  # explore, tests, git, handoff

# pro_20 profile
Agent(model="claude-opus-4-5", ...)    # arch, review only
Agent(model="claude-sonnet-4-5", ...)  # implementation (default)
Agent(model="claude-haiku-4-5", ...)   # lint, git, routine scan

# emergency profile
Agent(model="claude-haiku-4-5", ...)   # everything except critical
Agent(model="claude-sonnet-4-5", ...)  # critical path only
```

Never omit model in Agent calls — implicit default wastes budget.

_Note: Model IDs subject to change. Verify current names at platform.claude.com/docs/en/about-claude/models._

---

## Profile Change Log

| Date | From | To | Reason |
|------|------|----|--------|
| 2026-03-22 | — | pro_20 | Initial setup, dssd_claude_skill launch |

Update this table whenever profile changes. Include reason.

---

*Last updated: 2026-03-23*
*Owner: dssd_claude_skill v1*
