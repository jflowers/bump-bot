---
tag: github-actions
author: jay-flowers
category: gotcha
created_at: 2026-12-12T15:11:16Z
identity: github-actions-20261212T151116-jay-flowers
tier: draft
as_of: "bump-bot@08796747ade8e54546e9e233a6bb6b24c79ff545"
---

Removing an auto-merge gate before adding its replacement still strands the removed gate's enablements: GitHub auto-merge is persistent PR state owned by the enabling identity, so enablements the deleted in-repo GITHUB_TOKEN caller made (github-actions[bot]) survive the workflow's deletion, and the incoming gate's identity-keyed leave-alone rule neither adopts nor disables them. An orphaned PR merges as the old identity — starting no push workflows, the gap the replacement exists to close — and the circuit breaker fails open for it, because the acting gate disclaims every enablement it did not make. A "cut over by removing the old caller first; the interim fails closed" plan is true only for PRs awaiting their first enablement; enablements made before removal must be handed off explicitly: when the in-repo caller comes out, also disable the auto-merge it enabled and let the central gate re-enable under its own identity, or spec the new gate to adopt enablements made by the previous gate's identity. Otherwise the first gated merge used as the acceptance check can false-fail and trigger a documented revert of a working system. Refines github-actions-20261211T200410, whose remove-first option (and its parenthetical "the interim gate-less state fails closed") does not cover enablements made before removal.
