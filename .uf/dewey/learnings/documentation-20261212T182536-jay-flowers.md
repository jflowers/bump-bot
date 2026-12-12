---
tag: documentation
author: jay-flowers
category: pattern
created_at: 2026-12-12T18:25:36Z
identity: documentation-20261212T182536-jay-flowers
tier: draft
as_of: "bump-bot@001bfa27748a8e2daa09e1546f98052734a7339f"
---

Diff docs-plan enumerations in both directions. The observable-carry rule (documentation-20261211T214716) checks a docs task's topics against every new user-observable the change's artifacts assert; the inverse trip is also required: for each artifact the change creates, renames, or retires — scripts, test suites, workflows, files — grep the repo's documentation surfaces (README verification blocks, Development sections, quickstarts) for its old name; any hit outside the docs task's enumerated topics is an unowned staleness finding. Observed on bump-bot gate-app-token (PR 66, round 5): task 3.1 enumerated nine README topics, every one mapping into the merge-gate narrative sections, while the README's Development block named scripts/test-merge-gate.sh — the suite task 2.3 retires — and described the gate's tests as 'the workflow's own steps, read out with yq'; both go stale with no owner, and since README.md is that repo's only doc surface, nothing downstream would force the fix. Story-topic enumeration structurally never reaches this class; the retired-name-to-doc-surface grep is deterministic and cheap.
