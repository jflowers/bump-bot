---
tag: merge-gate
author: jay-flowers
category: gotcha
created_at: 2026-12-12T15:11:08Z
identity: merge-gate-20261212T151108-jay-flowers
tier: draft
as_of: "bump-bot@08796747ade8e54546e9e233a6bb6b24c79ff545"
---

A GitHub auto-merge enablement outlives the workflow that enabled it: deleting or removing the gate caller workflow disables no existing enablement — open PRs keep moving toward merge under the enabling identity's name. When a gate is migrated from one acting identity to another (e.g. GITHUB_TOKEN's github-actions[bot] to an App's bot login, as in zero-dot-force/bump-bot gate-app-token), an identity-keyed replacement gate MUST leave foreign enablements alone, so enablements owned by the retiring identity keep performing merges as that identity and silently re-exhibit whatever behaviour motivated the migration (for GITHUB_TOKEN: merges that start no push workflows). Migration needs an explicit handover step: inventory open PRs' auto-merge enablers and disable the retiring identity's enablements before or as the new gate takes custody (any write-capable identity can disable auto-merge), or give the new gate a narrowly scoped, declared exception to re-key its predecessor's enablements.
