---
tag: gatekeeping
author: jay-flowers
category: gotcha
created_at: 2026-12-12T18:25:33Z
identity: gatekeeping-20261212T182533-jay-flowers
tier: draft
as_of: "bump-bot@001bfa27748a8e2daa09e1546f98052734a7339f"
---

Deriving one policy-bearing default does not complete a mechanism-swap equivalence proof. bump-bot's gate-app-token design recorded a four-route derivation for fail-on-severity (action.yml no default:, getOptionalInput->undefined, z.enum().default('low'), README input table) and concluded the gate's floor was unchanged — but the incumbent action runs with every other input unsupplied (merge-gate.yml sets only base-ref, head-ref, comment-summary-in-pr), so its effective policy is the product of all defaults: fail-on-scopes, the license allow/deny lists, the GHSA allow/deny lists, warn-only. Any non-inert default among those means the compare-API replacement silently widens or narrows what the gate blocks — the exact failure the four superseded learnings documented, one axis over. Rule: when a swap claims an unchanged floor, derive or explicitly declare inert EVERY policy-bearing unsupplied input at the pinned revision, one line per input; and pin the replacement's handling of the commonest change shape (a version bump that stays inside an advisory range) with its own test fixture, since requirement readers follow the written artifact.
