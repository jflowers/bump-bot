---
tag: eval-fixture-design
author: jay-flowers
category: pattern
created_at: 2026-12-26T20:54:58Z
identity: eval-fixture-design-20261226T205458-jay-flowers
tier: draft
as_of: "bump-bot@2affc71e492bfd190bddef2b304b53f71ade26db"
---

Forwarding optional per-fixture configuration into a shared evidence builder as `VAR=${VAR:-}` while the builder itself applies `VAR=${VAR:-default}` keeps unset and empty equivalent, so fixtures that do not override behave exactly like production. bump-bot PR #271 uses this for BUDGET_PACKAGE: .eval/lib/setup-reviewer.sh forwards it to review/scripts/evidence.sh, the reviewer-cut fixture sets BUDGET_PACKAGE=3000 in case.env to exercise the production package-budget cut path with a ~14 KB fixture instead of a 200 KB package, and the other new fixtures forward an empty value that falls through to evidence.sh's 200000 default. Verified: evidence.sh line 32 uses the `:-` form, which defaults on both unset and empty.
