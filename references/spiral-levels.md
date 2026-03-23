# Spiral Levels (ICS — Iterative Complexity Scaling)

## 5 Levels with Measurable Criteria

| Level | Name | ALL criteria must be true | Claude behavior |
|-------|------|--------------------------|-----------------|
| L1 | Seed | No tests, no CI, <10 files | Scaffold everything. Explain every step. No abstractions. |
| L2 | Sprout | >10 tests, CI exists, .env.example | Add patterns incrementally. Suggest, don't enforce. |
| L3 | Growth | >100 tests, CI green, deploy-ready OR deployed | Enforce standards. Code review. Performance suggestions. |
| L4 | Mature | >500 tests, monitoring, <1% error rate, paying users | Architecture decisions. SLO tracking. Scale planning. |
| L5 | Scale | Multi-region, >10K users, team >3, DORA metrics tracked | Strategic consulting. Cost optimization. Chaos engineering. |

## Auto-Detection (Phase 0)
Count tests, check CI, check deploy history, check monitoring:
- TESTS: find . -name "*.test.*" -o -name "test_*" | wc -l
- CI: [ -f .github/workflows/* ] or [ -f .gitlab-ci.yml ]
- DEPLOY: git log --oneline | grep -c "deploy\|release"
- MONITORING: grep -r "sentry\|datadog\|prometheus" in deps

## Level Transitions (announced to user)
- L1→L2: "You have 15 tests and CI. Level 2 — I'll suggest patterns."
- L2→L3: "100+ tests, CI green, deploy-ready. Level 3 — enforcing code review."
- L3→L4: "Paying users detected. Level 4 — SLO and monitoring are priorities."
- L4→L5: "Multi-region, >10K users. Level 5 — strategic mode."

## What Changes Per Level

| Capability | L1 | L2 | L3 | L4 | L5 |
|-----------|----|----|----|----|-----|
| Code review | skip | suggest | enforce | strict | architecture-level |
| Testing | optional | unit tests | unit + integration | + E2E + load | + chaos + mutation |
| Deploy | manual | CI builds | CI/CD | blue-green | canary + multi-region |
| Monitoring | none | error tracking | + metrics | + SLO | + distributed tracing |
| Security | .gitignore | + secrets scan | + OWASP check | + pentest | + chaos engineering |
| Documentation | README | + API docs | + ADR | + runbooks | + architecture diagrams |

## Readiness Assessment (from R3 Gemini)
On first run in new repo, check:
1. Has README? Has tests? Has CI? Has .env.example?
2. Has deploy config? Has monitoring? Has error tracking?
3. Score 0-7 → map to level

## Override
User can force level in .local.md: `project_level: L3`
