---
tag: eval-fixtures
author: jay-flowers
category: gotcha
created_at: 2026-12-26T20:54:49Z
identity: eval-fixtures-20261226T205449-jay-flowers
tier: draft
as_of: "bump-bot@2affc71e492bfd190bddef2b304b53f71ade26db"
---

In bump-bot's reviewer evals, a budget-cut fixture's signal rows anchor on evidence.sh's exact left-out disclosure: "These N changed files were not shown at all (M source):" with the regex tail `\([0-9]+ source\):$`. evidence.sh builds that kind list only from the tiers of files actually left out, so the anchor holds only while the variant keeps every documentation-tier and entry-point file byte-identical to the base package — setup-widget-2.3.1-cut's README.md and action.yml match setup-widget-2.3.0 exactly, leaving src/main.js the sole left-out source file and keeping the line at "(1 source)". A future cut variant whose README.md or action.yml differs from the base adds ", K documentation" to that line and silently breaks the signal while the fixture-count check still passes. Tune cut variants so the budget lands mid-file in an early source file and only source-tier files remain unshown.
