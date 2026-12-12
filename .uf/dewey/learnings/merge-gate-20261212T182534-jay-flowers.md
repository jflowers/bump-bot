---
tag: merge-gate
author: jay-flowers
category: gotcha
created_at: 2026-12-12T18:25:34Z
identity: merge-gate-20261212T182534-jay-flowers
tier: draft
as_of: "bump-bot@001bfa27748a8e2daa09e1546f98052734a7339f"
---

A read-back verification on merge-enabling automation must define the terminal state its own success causes. Enabling auto-merge on a PR that already meets every GitHub-side requirement (as an hourly gate routinely does) can let GitHub merge it before the read-back lands, and a merged PR reads auto_merge as null — indistinguishable from an API failure unless the rule distinguishes them by reading the PR's state. bump-bot's gate-app-token spec (MG-FR-002/D4) mandates "if it is not the gate's login or cannot be read, turn auto-merge off and fail the run", so a faithful implementation fails its own run on the mainline success path and attempts disable-auto on a merged PR. Rule: treat a null read-back on a merged PR as success, reserve fail-the-run for a failed read on an open PR, and add a mid-run-merge fixture to the test task — otherwise the first real gated merge trips the gate's own alarm.
