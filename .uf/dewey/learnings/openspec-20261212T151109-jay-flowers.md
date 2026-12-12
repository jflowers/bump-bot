---
tag: openspec
author: jay-flowers
category: gotcha
created_at: 2026-12-12T15:11:09Z
identity: openspec-20261212T151109-jay-flowers
tier: draft
as_of: "bump-bot@08796747ade8e54546e9e233a6bb6b24c79ff545"
---

In UF hero repos, the loaded meta-prompt convention pack and the deployed OpenSpec scaffolding disagree on delta structure: the pack requires capability-prefixed FR id lines opening each requirement body (MP-013), a requirement-numbering allocation header opening each delta (MP-014), stable FR ids (MP-002), and under-72-column prose wrap (MP-004), while the repo's openspec schema templates (openspec/schemas/<schema>/templates/spec.md) generate deltas with none of these and every existing change delta follows the template. Deltas authored from the template therefore arrive at Divisor review structurally non-compliant with the pack even when they match repo precedent exactly. Observed reviewing zero-dot-force/bump-bot PR #66 (gate-app-token): its delta matched the template and all four active changes precisely, yet missed the pack's id/allocation-header/wrap MUSTs. Until the template and the pack are reconciled, reviews will keep re-litigating the same divergence; fixing the template (and the pack's claim to consolidate documented conventions) once makes every generated delta compliant.
