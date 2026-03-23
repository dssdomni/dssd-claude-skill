## Problem
104 patterns identified across 17 research reports. Loading all = decision paralysis + context overflow.
Solution: 3-tier progressive loading.

## Level 1: ALWAYS LOADED (10 patterns, ~100 tokens in SKILL.md)

These work for ANY project at ANY stage:
1. dssd_prism (7 self-check questions)
2. Git commit discipline (conventional commits, atomic changes)
3. Secret management (never hardcode, .env + .env.example)
4. Error handling (no bare except, always log)
5. Test before commit (at least smoke test)
6. Structured logging (JSON, levels, timestamps)
7. Health endpoint (/healthz for every service)
8. .env.example sync (update when adding env vars)
9. Progressive Disclosure (load references on demand)
10. Handoff on session end (never skip)

## Level 2: AUTO-DETECTED (20 patterns, loaded by project files)

SKILL.md Phase 0 scans project and auto-loads relevant references.

| Trigger (file/dir detected) | Load reference | Key patterns |
|-----|------|------|
| Dockerfile, docker-compose.yml | infra-patterns.md §Deploy | Multi-stage, health check, .dockerignore |
| *.test.*, pytest.ini, jest.config | guardrails.md §TDD | TDD guard, coverage, mutation testing |
| aiogram in requirements.txt | domain-knowledge.md §Telegram | Webhook, FSM, payments, mini-apps |
| next.config.*, nuxt.config.* | domain-knowledge.md §Web | SSR/SSG decision, ISR, Lighthouse |
| Podfile, build.gradle, expo | domain-knowledge.md §Mobile | Platform-specific, shared logic |
| stripe, yookassa in deps | domain-knowledge.md §Payments | Webhook verify, idempotency |
| .github/workflows/ | infra-patterns.md §CI | Pipeline optimization, secrets |
| terraform/, *.tf | infra-patterns.md §IaC | Module patterns, state |
| alembic/, migrations/ | infra-patterns.md §DB | Zero-downtime, expand-contract |
| k8s/, helm/ | infra-patterns.md §K8s | HPA, probes, resource limits |
| redis in deps | infra-patterns.md §Cache | TTL, invalidation, stampede |
| celery, temporal in deps | infra-patterns.md §Jobs | Retry, DLQ, idempotency |
| langchain, crewai, langgraph | domain-knowledge.md §Agents | Framework selection, memory |
| CODEOWNERS | domain-knowledge.md §Team | Bus factor, review culture |
| Multiple apps/ or packages/ | domain-knowledge.md §Monorepo | Turborepo, selective builds |
| supabase/ | infra-patterns.md §DB | RLS, migrations, local Docker |
| sentry in deps | infra-patterns.md §Monitoring | Source maps, alert routing |
| prometheus, grafana in deps | infra-patterns.md §Monitoring | Golden signals, SLO |
| No README.md | communication-style.md §Onboarding | Generate tour |
| No tests found | guardrails.md §TDD | Start with TDD |

## Level 3: ON-DEMAND (74 patterns, loaded by user request)

When user explicitly asks about a topic, load the relevant section.

| User says | Load |
|-----------|------|
| "deploy", "release", "production" | infra-patterns.md full |
| "scale", "performance", "slow" | infra-patterns.md §Scale + §Cache |
| "payment", "billing", "subscription" | domain-knowledge.md §Payments |
| "I'm new", "explain", "what is" | communication-style.md full |
| "team", "onboard", "review" | domain-knowledge.md §Team |
| "mobile", "app", "iOS", "Android" | domain-knowledge.md §Mobile |
| "desktop", "Electron", "Tauri" | domain-knowledge.md §Desktop |
| "API", "REST", "GraphQL" | domain-knowledge.md §API |
| "agent", "orchestrate", "multi-agent" | domain-knowledge.md §Agents |
| "database", "schema", "migration" | infra-patterns.md §DB |
| "monitor", "alert", "SLO" | infra-patterns.md §Monitoring |
| "security", "vulnerability", "OWASP" | guardrails.md §Security |
| "idea", "validate", "MVP" | domain-knowledge.md §Idea |
| "pricing", "freemium", "revenue" | domain-knowledge.md §Pricing |
| "CLI", "command line" | domain-knowledge.md §CLI |

## Rules
1. Level 1 = always in memory, zero token cost (part of SKILL.md)
2. Level 2 = auto on Phase 0, user doesn't notice
3. Level 3 = explicit trigger, loaded once per session
4. After /compact: only reload Level 1 + current task's Level 2
5. Never load >3 references simultaneously (context budget)
