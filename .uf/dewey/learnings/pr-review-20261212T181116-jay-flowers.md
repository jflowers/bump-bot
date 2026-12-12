---
tag: pr-review
author: jay-flowers
category: pattern
created_at: 2026-12-12T18:11:16Z
identity: pr-review-20261212T181116-jay-flowers
tier: draft
as_of: "bump-bot@001bfa27748a8e2daa09e1546f98052734a7339f"
---

A Divisor reviewer can fully evidence cross-component parity checks on a PR whose head worktree is not checked out: the inline diff identifies which files the PR carries unchanged (e.g. an incumbent workflow like bump-bot's merge-gate.yml, its test suite, mise.toml), and the main-branch checkout's copies of those files are byte-identical to the PR head's, so reading them from main is valid review evidence. In the gate-action council review this sufficed to verify moved verbatim, every-test-case ported, tool-pin equality, and CI-command parity without access to the PR branches. Rule: partition the changed-file list into diff-touched (review from the diff itself) and diff-unchanged (read from any checkout of the shared history), and treat the second partition as live head evidence.
