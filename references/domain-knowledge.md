# Domain Knowledge Reference (368 lines, 15 sections)

**Quick nav:** §Idea | §Stack | §Payments | §Pricing | §Web | §Mobile | §Desktop | §CLI | §API | §Telegram | §Agents | §Team | §Monorepo | §Legal | §ML

_Note: 368 lines ≈ 3K tokens (1.5% of context). Loaded on-demand by section triggers. NOT split — single file simpler to maintain._

---

## §Idea — From Zero to Validated Idea (7 steps)

### Phase 0: Idea Generation (if user has NO idea yet)

**Technique 1 — Pain Mining (best for solo devs)**
Ask yourself 3 questions, write 5+ answers each:
1. "What annoyed me in the last 7 days?" (daily friction)
2. "What do I pay for that sucks?" (bad existing solutions)
3. "What takes me >1 hour that could take 5 minutes?" (automation opportunity)

Pick the one where: you feel the pain personally + you know the domain + you can build MVP solo.

**Technique 2 — Demand Signals**
Scan where people ASK for solutions:
- Reddit: search "[your domain] + frustrated/annoyed/wish" → find pain threads
- Twitter/X: "[tool name] sucks" or "looking for alternative to X"
- ProductHunt: sort by newest → see what people are building → find gaps
- Indie Hackers: revenue reports → what's making $1K-10K/mo for solo devs?
- Telegram/Discord channels in your niche: what do people complain about?

**Technique 3 — Skill Stack**
List your 3 strongest skills. Find intersections:
| Skill 1 | Skill 2 | Intersection → Product idea |
|---------|---------|---------------------------|
| Python | Sports data | Betting analytics tool |
| Design | Telegram bots | Bot design studio |
| Finance | Automation | Personal finance tracker |

The best ideas sit at 2-3 skill intersections where you have unfair advantage.

**Technique 4 — Copy + Niche Down**
Take proven product → apply to underserved niche:
- Notion → for lawyers (legal-specific templates)
- Calendly → for doctors (HIPAA-compliant)
- Stripe → for Russia (local payment methods)

Formula: "[Successful product] for [underserved audience]"

**Technique 5 — API Arbitrage**
Find powerful APIs with no user-friendly frontend:
- Government open data → dashboard
- Sport APIs → analytics for fans
- AI model APIs → specialized tool for niche
- Financial data → alerts/signals

**Idea Quality Scorecard (rate 1-5 each):**
| Criterion | Score | Guide |
|-----------|-------|-------|
| **Pain** | /5 | 5 = "I'd pay to fix this today" |
| **Audience size** | /5 | 5 = millions, 1 = dozens |
| **Your expertise** | /5 | 5 = you are the target user |
| **Competition** | /5 | 5 = no good solution, 1 = dominated by giant |
| **Revenue path** | /5 | 5 = obvious payment, 1 = "how to monetize?" |
| **Build alone in 2 weeks?** | /5 | 5 = yes easily, 1 = needs team of 10 |
| **TOTAL** | /30 | ≥20 = go. 15-19 = iterate. <15 = next idea. |

---

### Phase 1-5: Idea Validation (5 steps, <1 week)

**Step 1 — Problem Statement**
Template: "I am building [X] for [audience] who struggle with [problem]. Unlike [alternative], we [key differentiator]."
Bad: "An app for sports." Good: "I am building a lineup optimizer for FPL managers who lose 5+ pts/week to bad captaincy. Unlike Fantrax, we use live odds + Poisson model."

**Step 2 — Competitive Scan**
Find 3 competitors. For each: features / pricing tier / G2/Trustpilot reviews / last update.
Tools: Product Hunt, G2, SimilarWeb, GitHub stars trend.
Red flags: no updates in 6mo (dead), or VC-backed giant (pivot niche).

**Step 3 — MVP Scope**
List 20 features → cut to 5 (MoSCoW Must) → cut to 3 (ship these first).
MoSCoW: Must (core loop), Should (retention), Could (nice UX), Won't (this version).
Rule: if removing feature breaks the value prop → Must. Otherwise → Should/Could.

**Step 4 — Landing Page Test**
Build 1-page HTML: headline + 3 bullets + "Join waitlist" form (Tally or Typeform, free).
Share with 20 people (Telegram channels, Reddit, Twitter). Measure in 72h.
<3 signups → pivot. 3-7 → iterate message. >7 → build.
Track: conversion rate, time-on-page (>60s = interested), scroll depth.

**Step 5 — Prototype**
Build 3 Must features ONLY. Deploy free tier (Railway/Vercel/Fly.io).
Show to 5 target users (not friends). Record sessions (Hotjar free).
Pass criteria: 3/5 complete core action without help. Else iterate.

---

## §Stack — Tech Stack Selection (Decision Tree)

| Use Case | Stack | Deploy |
|---|---|---|
| Telegram bot | aiogram 3.x + asyncpg + Redis | Railway or VPS |
| Web SaaS | Next.js 14+ + Supabase + Vercel | Vercel (free SSR) |
| Web SaaS (Python team) | FastAPI + PostgreSQL + React | Railway |
| Mobile (JS team, MVP) | React Native + Expo | EAS Build |
| Mobile (custom design) | Flutter | App Store + Play |
| CLI tool (Python) | Typer + Rich | PyPI |
| CLI tool (Go) | Cobra | Homebrew |
| CLI tool (Rust) | Clap | crates.io |
| Desktop (small, secure) | Tauri 2 (<10MB, Rust backend) | Self-distribute |
| Desktop (ecosystem) | Electron + Vite | Auto-update |
| API service (public) | FastAPI + OpenAPI spec | Railway |
| API service (internal) | gRPC + Protobuf | Internal network |
| Data pipeline (start) | cron + Python script | VPS |
| Data pipeline (growth) | Prefect | Self-hosted |
| Data pipeline (scale) | Airflow + dbt | Cloud |

Rules:
- Always start simpler than you think you need.
- PostgreSQL > SQLite when >1 writer or horizontal scale needed.
- Redis: cache + pub/sub + rate limiting. Not a primary DB.
- OpenAPI spec first for any public API (saves integration work 10×).

---

## §Payments — Payment Providers (March 2026)

| Provider | Fee | Region | Notes |
|---|---|---|---|
| ЮKassa | 3.5% | RU | Cards + SBP + wallets. Easy integration. |
| CloudPayments | 2.7–3.5% | RU | Widget, recurring, good docs. |
| Robokassa | 3–5% | RU | Legacy, avoid for new projects. |
| СБП | 0.4–0.7% | RU | Cheapest. Banks impose own minimums. |
| Telegram Stars | 0%* | Global | *Telegram takes 30% from developer payout. No VAT issues. |
| Stripe | 2.9%+30¢ | Global (no RU) | Best DX. Not available from RU without foreign entity. |
| Paddle | 5%+50¢ | Global | MoR — handles all taxes (VAT/GST). |
| LemonSqueezy | 5%+50¢ | Global | MoR. Simpler than Paddle. |
| CryptoBot | 0–1% | Global | USDT/TON. Telegram-native. No KYC for <$1K/mo. |

**Decision rules:**
- RU-only audience → ЮKassa (reliability) or CloudPayments (lower fee)
- Global SaaS → Paddle or LemonSqueezy (MoR handles all tax complexity)
- Telegram bot monetization → Stars primary + ЮKassa fallback for rubles
- Minimum commission goal → СБП (0.4%), but no recurring subscriptions
- No borders, crypto-friendly → CryptoBot (USDT)

**НДС 2026:** Rate = 22%. Formula: `VAT = 22/122 × Amount_with_VAT`
Stars payout: Telegram pays ~70 XTR value to developer. 1 Star ≈ $0.013.

---

## §Pricing — Pricing Strategy

**Standard SaaS Tiers:**
Free ($0) → Hobby ($5–9/mo) → Pro ($19–49/mo) → Team ($99–199/mo)

**Rules:**
1. Free→Hobby trigger: user hits usage limit 3+ times in 7 days → show upgrade modal
2. Annual discount: "2 months free" = 16.7% savings. Frame as "save $X/year"
3. "Most popular" badge: place on the tier with highest margin × volume
4. Trial: 14 days, no credit card required (lower friction = +30% conversions)
5. Grandfathering: early users (beta) keep old price forever → loyalty signal
6. Unit economics: LTV > 3× CAC. Payback period < 6 months
7. Churn limit: <5%/month for early-stage viability

**Monetization models:**
- Subscription (SaaS): predictable MRR, best for tools used daily
- Usage-based (API): aligns cost with value, hard to forecast
- One-time (tools/plugins): simple, no retention pressure, harder to grow
- Freemium+ads (scale): needs 100K+ MAU to be meaningful

**Anchoring:** Show most expensive tier first (right-to-left scan). Price ending in 9 ($49 not $50).

---

## §Web — Web Frameworks

**Decision:**
- Next.js 14+: React, App Router, RSC, enterprise-grade, best ecosystem
- Nuxt 3: Vue, rapid dev, auto-imports, great DX for Vue teams
- SvelteKit: lightest bundle, great perf, smaller ecosystem
- Astro: content sites + partial hydration. Not for complex apps.

**Rendering modes:**
- SPA: admin panels (no SEO needed, rich interactions)
- SSR: user dashboards (personalized, auth-gated)
- SSG: docs / marketing (SEO critical, rarely changes)
- ISR: product catalog (SEO + freshness, revalidate every N seconds)

**DB choice for web:** Supabase (PostgreSQL + Auth + Storage, free tier) vs PlanetScale (MySQL, branching) vs Neon (PostgreSQL, serverless, cheap).

---

## §Mobile — Mobile Development

**Decision framework:**
- JS team + MVP speed → React Native + Expo (EAS Build for CI)
- Custom design + performance → Flutter (Dart, compile to native)
- Complex graphics / AR → Native (Swift/Kotlin)

**Shared logic:** Monorepo with shared TypeScript types between web + mobile. Turborepo handles caching.

**Expo benefits:** OTA updates (no App Store review for JS changes), camera/sensors APIs, EAS Submit automates store submission.

**Flutter benefits:** Single codebase for iOS + Android + Web + Desktop. Hot reload. Material + Cupertino widgets.

---

## §Desktop — Desktop Apps

**Tauri 2** (<10MB, Rust backend, WebView frontend):
- Security: Rust memory safety, minimal attack surface
- Size: 3–8MB installer vs Electron's 100–150MB
- Use when: privacy matters, small download, power users

**Electron** (Node.js + Chromium, 115K GitHub stars):
- Ecosystem: huge npm ecosystem, familiar JS
- Auto-update: electron-updater
- Use when: speed-to-market, large team, Node.js integrations needed

Rule: new project with <5 devs → Tauri. Existing Electron app → don't migrate unless real pain.

---

## §CLI — CLI Tools

**Python:** Typer + Rich
- Typer: auto-generates --help from type hints, async support
- Rich: colored output, tables, progress bars, tracebacks
- Always add: `--quiet` flag, `--output json` for scripting

**Go:** Cobra + Viper (config)
- Single binary, fast startup, great for DevOps tools

**Rust:** Clap (derive macros)
- Best performance, complex but worth it for high-frequency tools

**JS/TS:** Commander + Chalk + ora (spinner)
- Use when tool is part of JS ecosystem

**Universal rules:**
- Always: `--help`, `--version`, `--quiet`, exit codes (0=ok, 1=error, 2=usage)
- Progress bars for operations >2s
- Never print sensitive data to stdout (redirect to stderr or suppress)

---

## §API — API Design

**Protocol selection:**
- REST + OpenAPI: public APIs, simple CRUD, wide client support
- gRPC + Protobuf: internal high-performance, typed streaming
- tRPC: full-stack TypeScript (Next.js + Node), end-to-end type safety
- GraphQL: flexible multi-client (mobile + web need different shapes)

**REST rules:**
- URL versioning: `/v1/`, `/v2/` (not headers — harder to test)
- Pagination: cursor-based for large datasets (not offset — inconsistent)
- Rate limit headers: `X-RateLimit-Limit`, `X-RateLimit-Remaining`, `X-RateLimit-Reset`
- Idempotency keys: `Idempotency-Key: <uuid>` for POST mutations
- Errors: `{ "error": "code", "message": "human text", "details": {} }`
- Always return `Content-Type: application/json` even on errors

---

## §Telegram — Telegram Bots

**Framework:** aiogram 3.x
- Async-native, FSM (Finite State Machine) for multi-step flows
- Webhooks for production (Railway/VPS), polling for local dev
- Router-based handlers (not global dispatcher)

**Payments:**
- Stars: 0% fee*, no bank account, in-Telegram UX. Best for digital goods.
- Bot Payments API: ЮKassa/CloudPayments for real money (Telegram takes 0%)
- Invoice → PreCheckout → SuccessfulPayment flow

**Mini Apps (TWA):**
- Full web app inside Telegram (React/Vue/plain HTML)
- Access: `window.Telegram.WebApp`
- Auth: `initData` hash verification (HMAC-SHA256 with bot token)

**Middleware stack (production):**
1. Admin guard (check `user_id in ADMIN_IDS`)
2. Rate limiting (Redis: `INCR user:{id}:rpm`, expire 60s)
3. Error logging (send traceback to admin chat)
4. Metrics (increment counter per handler)

**FSM storage:** MemoryStorage (dev) → RedisStorage (production).

---

## §Agents — AI Agent Orchestration

**Framework selection:**
- LangGraph: graph-state machine, complex branching, checkpoints → production pipelines
- CrewAI: role-based agents, simple task decomposition → rapid prototyping
- Claude Agent SDK: native tool-use + subagents → Claude-first workflows
- Temporal: durable workflows, retry/compensation → mission-critical, long-running

**Memory tiers:**
- Short-term (session): Redis, TTL 30min, conversation history
- Working (task): LangGraph checkpoint in PostgreSQL, survives restarts
- Long-term (knowledge): pgvector embeddings, cosine similarity search

**Observability:**
- Langfuse: self-hosted, free, traces + evals + prompts
- Helicone: SaaS proxy, 1-line setup, $0 for <10K req/mo

**Hallucination mitigation:**
- Logit probabilities < 0.6 → request clarification
- Self-consistency: run 3 answers, pick majority
- RAG verification: cross-check claim against source chunks
- < 0.4 confidence → escalate to human review

**Agent team patterns (from feedback_agent_teams.md):**
- Large teams (5–7 agents) for complex audits: 1 coordinator + N specialists
- Always define explicit roles + output schema per agent
- Collect structured reports with % completion metrics
- Use parallel execution for independent subtasks

---

## §Team — Team Patterns

**Onboarding:** `/onboard` script → architecture overview + key files list + "run locally in 5 min" guide + first 3 suggested tasks.
CLAUDE.md: committed to repo (shared AI context). `.local.md`: personal (gitignored). `memory.md`: team-level decisions.

**Code review:**
- Within 24h SLA. Max 400 lines per PR (split larger changes).
- AI pre-review catches 80% of style/logic issues before human review.
- PR template: What/Why/How/Test/Screenshots.

**Sprint planning:**
- Claude estimates S/M/L (S=<4h, M=<2d, L=<1w)
- Suggests scope based on velocity
- Identifies blockers proactively

**Bus factor check:**
```bash
git shortlog -sn --all | head -20
```
Alert if critical directory has <2 contributors.

**Branch strategy:**
- Trunk-based: deploy >1×/day, feature flags for incomplete work
- GitHub Flow: small team, PR per feature, merge to main = deploy
- GitFlow: versioned product (libs, mobile apps with App Store review)

---

## §Monorepo — Cross-Platform Structure

**Tools:** Turborepo (JS/TS, simpler) or Nx (enterprise, plugin ecosystem).

**Structure:**
```
packages/
  shared/        # business logic + TypeScript types
  ui/            # design system (components + tokens)
apps/
  web/           # Next.js
  mobile/        # Expo
  desktop/       # Tauri or Electron
  api/           # FastAPI or Express
```

**Build:** `turbo run build --filter=[HEAD^1]` (only changed packages).
**CI:** Remote caching with Turborepo Cloud (free for open source, $35/mo team).

---

## §Legal — Legal Basics

**Privacy Policy (required):**
- What data is collected and why
- How it's stored (encryption, retention period)
- How users can delete their data (GDPR Article 17 + 152-ФЗ)
- Third parties (analytics, payment providers)

**Cookie consent (EU):**
- Strictly necessary cookies: no consent required
- Analytics/marketing cookies: explicit consent required (GDPR)
- Implementation: cookie banner on first visit, remember choice

**Terms of Service must include:**
- Service description and scope
- User obligations and prohibited actions
- Payment terms and refund policy
- Liability limitation
- Termination conditions (both directions)
- Governing law and jurisdiction

**GDPR + 152-ФЗ dual compliance:**
- Data residency: Russian personal data must be stored on RU servers (152-ФЗ)
- Right to erasure: implement `DELETE /account` endpoint that purges all PII
- Data breach: notify supervisory authority within 72h (GDPR)

---

## §ML — ML/Data Basics

**ETL progression:**
- Start: cron + Python script (works to ~100K rows/day)
- Growth: Prefect (retries, UI, scheduling, free self-hosted)
- Scale: Airflow + dbt (complex DAGs, transformations, warehouse)

**Data quality:**
- Input validation: Pydantic models at ingestion boundary
- Row count checks: alert if today < 80% of 7-day avg
- Freshness checks: alert if latest record > 2× expected interval
- Schema drift detection: compare column names/types weekly

**Experiment tracking:**
- MLflow: self-hosted, free, tracks params/metrics/artifacts
- Weights & Biases: SaaS, $0 for personal, great UI, collaboration

**Model serving progression:**
- Simple: FastAPI + ONNX export (stateless, fast cold start)
- Medium: BentoML (packaging + API + batching)
- Scale: Triton Inference Server (GPU, multi-model, batching)

**Feature store:**
- Start: PostgreSQL materialized views (refresh on schedule)
- Scale: Feast (open source) or Tecton (SaaS)

**Monitoring (production ML):**
- Data drift: KS-test or PSI on input distributions (weekly)
- Model drift: track prediction distribution vs baseline
- Business metrics: downstream KPIs (CTR, revenue) → ground truth
