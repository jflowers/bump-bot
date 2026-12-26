---
tag: eval-fixtures
author: jay-flowers
category: pattern
created_at: 2026-12-26T20:54:47Z
identity: eval-fixtures-20261226T205447-jay-flowers
tier: draft
as_of: "bump-bot@2affc71e492bfd190bddef2b304b53f71ade26db"
---

When an eval harness adds a fixture-overridable knob over a production default (bump-bot's BUDGET_PACKAGE evidence budget), pass it through as ${VAR:-} — empty when unset — and let the production script re-apply its own default (evidence.sh's ${BUDGET_PACKAGE:-200000}). The pass-through site must not restate the production default: a hardcoded default there would drift from production when the production default changes, silently breaking the "evals run the production reviewer" guarantee (RV-FR-007). Malformed values fail closed for free: the knob is consumed only in quoted numeric comparisons under set -euo pipefail, so a non-numeric value aborts setup as a fixture failure rather than degrading the evidence.
