# infra-patterns.md — Infrastructure Decision Trees
# Source: Round 2 research (5 reports, 175 entries). Condensed for Claude skill context.

## §Deploy — Deploy Decision Tree

Q: Where to deploy?
- Static site → Vercel/Cloudflare Pages (free)
- Full-stack web → Vercel (frontend) + Railway (backend) or Supabase (BaaS)
- Telegram bot → Railway ($5/mo) or VPS (Hetzner €4/mo)
- API service → Railway or Fly.io (global)
- Heavy compute → AWS/GCP (managed) or Hetzner (cheap)
- Don't know → Railway (simplest full-stack)

Deploy strategies: Rolling (default), Blue-Green (zero downtime), Canary (risk reduction)
Feature flags: Unleash (self-hosted, free) or LaunchDarkly (SaaS, enterprise)
Dockerfile: multi-stage (builder→runtime), .dockerignore, USER nonroot, HEALTHCHECK
CI/CD: GitHub Actions (free), GitLab CI (self-hosted option)
Preview envs: Vercel (auto), Railway (PR integration), custom (GH Actions + Fly.io)
Release: Conventional Commits + semantic-release → auto changelog + version bump

## §DB — Database Decision Tree

Q: Which database?
- Prototype → SQLite (zero setup)
- Production SaaS → PostgreSQL (Supabase free tier or Neon serverless)
- Need caching → + Redis (Upstash serverless or self-hosted)
- Analytics/logs → + ClickHouse or DuckDB
- Vector search → PostgreSQL + pgvector
- Multi-tenant → PostgreSQL + RLS (NOT schema-per-tenant until >1000 tenants)

Migrations: always expand-contract (add column nullable → backfill → set NOT NULL → drop old)
NEVER: DROP COLUMN while old code runs, rename column without alias, ALTER TYPE on large table without new column
Query optimization: EXPLAIN ANALYZE every new query, add indexes on FK, use pg_stat_statements
Connection pooling: PgBouncer (pool_mode=transaction), max_client_conn based on app concurrency
Backup: pg_dump daily + WAL streaming for PITR. Test restore monthly.
ORM: SQLAlchemy 2.0 (Python), Prisma (TS), Drizzle (TS lightweight). Always selectinload for N+1.

## §Monitoring — Monitoring Decision Tree

Q: What monitoring?
- MVP → Sentry (errors, free tier) + /healthz endpoint
- Production → + structured logging (JSON) + correlation IDs
- Growth → + Prometheus/Grafana (metrics) + SLO/error budget tracking
- Scale → + distributed tracing (OpenTelemetry → Jaeger/Tempo) + chaos engineering

SLO template: 99th percentile latency < 200ms, availability > 99.9%
Error budget: 1 - SLO = allowed failures per month
Alert rules: error rate > 5% for 5 min → P1. p99 latency > 1s → P2
Golden signals: latency, traffic, errors, saturation
Health endpoint: /healthz checks DB connect + cache ping + queue length < threshold

## §Resilience — Resilience Decision Tree

Q: What resilience patterns?
- Any external API → Retry (3x, exponential backoff, jitter via tenacity)
- Critical dependency → + Circuit breaker (pybreaker: 5 failures in 10s → open 30s)
- Background jobs → + Dead letter queue + idempotency keys
- Multi-service → + Timeout propagation (context/headers) + bulkhead (asyncio.Semaphore)
- Payments → ALWAYS idempotency keys (client-generated UUID, DB unique constraint)
- Global → + Chaos engineering (Toxiproxy for network faults, Litmus for K8s)

Graceful shutdown: SIGTERM → drain connections → finish in-flight → close DB → exit
Incident response: P1 (page→mitigate→communicate→RCA), P2 (email→fix→postmortem)
Dependency updates: weekly security (auto-merge if tests pass), monthly minor, quarterly major

## §Scale — Scaling Decision Tree

Q: When to scale?
- Single server saturated (CPU>80%, RAM>90%) → vertical scale first (bigger instance)
- Vertical maxed → horizontal (add replicas + load balancer)
- DB bottleneck → read replicas first, then connection pooling, then sharding
- Sharding when: >100GB single table or >10K writes/sec. By tenant_id (SaaS) or time (logs)
- Caching: Redis with TTL + jitter (prevent stampede). Cache-aside pattern. Pub/sub invalidation
- CDN: every static asset through Cloudflare/CloudFront. Images → auto WebP/AVIF
- Cost optimization: right-size containers, spot instances for batch, auto-scale to zero dev/staging
- Queue at scale: Redis Streams → Kafka when >10 agents or >1000 events/sec
- Global: multi-region deploy + read replicas. DNS routing. Data residency (GDPR→EU)

## §K8s — Kubernetes Patterns

HPA: kubectl autoscale deploy --cpu-percent=70 --min=3 --max=10
Probes: livenessProbe (lightweight /healthz), readinessProbe (DB+cache check), startupProbe (slow init)
Resources: always set requests AND limits. Start with requests=limits, tune after profiling.
PDB: PodDisruptionBudget minAvailable=1 for availability during voluntary disruptions
NetworkPolicy: deny-all default, allow only needed ports
Secrets: never in manifests. Use External Secrets Operator or sealed-secrets.

## §CI — CI/CD Patterns

GitHub Actions: cache dependencies (actions/cache), parallel jobs, path filters for monorepo
Security in CI: Trivy scan on Docker images, Gitleaks for secrets, OWASP dependency check
Preview: deploy PR to temp env, post URL as comment, auto-destroy on close
Kill switch: CI job output "CRITICAL_VULNERABILITY_FOUND" → block merge

## Production Readiness Checklist

Before ANY deploy to production:
- [ ] Health endpoint responds 200
- [ ] Structured logging with correlation IDs
- [ ] Error tracking (Sentry) configured
- [ ] Secrets in env vars (not hardcoded)
- [ ] Backup configured and tested
- [ ] Monitoring dashboard exists
- [ ] Rollback plan documented
- [ ] Load test passed (basic k6)
- [ ] Security scan clean (no critical CVEs)
- [ ] HTTPS enforced
Claude BLOCKS deploy if <8/10 checks pass.
