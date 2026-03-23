# dssd_claude_skill

Universal development skill for Claude Code. Self-validates with 7-spectra analysis (dssd_prism), adapts to user level, manages context intelligently.

## What It Does

- **dssd_prism**: 7-question self-validation before every task (real problem? hardest available? code or docs? blast radius? real or mock? revenue vector? honest assessment?)
- **Trust modes**: T1 (guided) → T5 (full trust) — controls what Claude does autonomously
- **Timeline estimation**: Additive formula calibrated for Claude's actual speed, not human speed
- **Anti-pattern shield**: Prevents idle loops, doc-as-work, cherry-picking easy tasks
- **Progressive reference loading**: 17 reference files loaded on-demand, max 3 simultaneously
- **Model routing**: Opus for architecture, Sonnet for implementation, Haiku for routine
- **Status footer**: Every response ends with time/context/trust/tasks status

## Install

```bash
# From GitHub
claude skill install github:dssdomni/dssd-claude-skill

# Or manually
git clone https://github.com/dssdomni/dssd-claude-skill.git ~/.claude/skills/dssd_claude_skill
```

## Structure

```
dssd_claude_skill/
├── SKILL.md                          # Main skill file (loaded by Claude Code)
├── README.md                         # This file
├── references/                       # 17 reference files (loaded on demand)
│   ├── dssd-prism.md                 # 7-spectra task validation
│   ├── dssd-timeline.md              # Additive time estimation (Claude-calibrated)
│   ├── audit-patterns.md             # 15 destructive patterns from 200+ file audit
│   ├── hard-blocks.md                # 12 absolute prohibitions (all trust modes)
│   ├── routing-matrix.md             # Model selection by task type
│   ├── communication-style.md        # User level detection + adaptation
│   ├── context-protocol.md           # Session lifecycle management
│   ├── handoff-template.md           # Session end handover format
│   ├── process-compliance.md         # 7-check self-audit
│   ├── spiral-levels.md              # Project maturity assessment
│   ├── pattern-routing.md            # Auto-detect project type
│   ├── domain-knowledge.md           # Tech stack, payments, pricing
│   ├── infra-patterns.md             # Deploy, DB, monitoring
│   ├── guardrails.md                 # Security-sensitive code rules
│   ├── cleanup-patterns.md           # Disk space management
│   ├── vscode-optimization.md        # Editor performance
│   └── test-sessions.md              # Test session data
├── agents/
│   └── skill-reviewer.md             # Optional L-task reviewer agent
└── scripts/
    ├── session-health.sh             # Hardware class detection
    └── session-boot-hook.sh          # Session initialization
```

## Key Concepts

### dssd_prism (7 Spectra)

Before every task, Claude answers 7 questions:

| # | Question | Kills |
|---|----------|-------|
| Q1 | Real problem with data? | Architecture without users |
| Q2 | Hardest available task? | Cherry-picking easy work |
| Q3 | Code or document? | Doc-as-work pattern |
| Q4 | Blast radius + rollback? | Cascading failures |
| Q5 | Real data or stubs? | Stub-as-integration |
| Q6 | Revenue vector? | $200/mo cost, $0 revenue |
| Q7 | What remains untested? | Inflated readiness |

### Timeline Estimation (Additive, Not Multiplicative)

Old (human-speed, multiplicative): `10м × 1.3 × 1.5 × 1.2 = 23м` for a 2-minute task.

New (Claude-calibrated, additive): `0.5м base + 0.3м × extra_files + 2м test + 1м push = 3.8м`

Calibrated on real session data: plan 38м vs actual 31м (1.2× — acceptable).

### Trust Modes

| Mode | S-task | M-task plan | Git push | DB migration |
|------|--------|-------------|----------|-------------|
| T1 Guided | Ask | Ask | Ask | Ask |
| T4 Autonomous | Auto | Auto | Auto | Ask |
| T5 Full Trust | Auto | Auto | Auto | Auto |

12 hard blocks apply in ALL modes (no `rm -rf /`, no `git push --force`, no hardcoded secrets).

## Configuration

Create `~/.claude/dssd_claude_skill.local.md`:

```yaml
---
subscription: max_200      # or pro_20, free_sonnet
trust_mode: T2             # T1-T5
timezone: Europe/Moscow
language: ru
deadline_type: soft        # or hard
---
```

## Origin

Built from 17 research reports across 7 AI models (Claude, GPT-4, Gemini, DeepSeek, Grok, Perplexity, Mistral). 104 patterns extracted, 15 destructive anti-patterns identified from 200+ file audit of a real monorepo with 12 bots and 3600+ tests.

## License

MIT
