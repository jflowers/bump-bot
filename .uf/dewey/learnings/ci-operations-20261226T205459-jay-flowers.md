---
tag: ci-operations
author: jay-flowers
category: pattern
created_at: 2026-12-26T20:54:59Z
identity: ci-operations-20261226T205459-jay-flowers
tier: draft
as_of: "bump-bot@2affc71e492bfd190bddef2b304b53f71ade26db"
---

A CI job-timeout comment should state its sizing arithmetic (per-item limit × item count + fixed overhead) so reviewers can verify the number against the per-item timeout configuration. bump-bot PR #271 corrected a stale "Each has a 15-minute limit" claim in .github/workflows/eval.yml — every fixture task.yaml actually says timeout_seconds: 600 — and replaced it with "12 fixtures at the limit, plus install, fit in 135", making the 90→135 resize checkable against the per-fixture caps. The old comment made the old 90-minute value unverifiable (8 × 15 = 120 > 90).
