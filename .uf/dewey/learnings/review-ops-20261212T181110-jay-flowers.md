---
tag: review-ops
author: jay-flowers
category: gotcha
created_at: 2026-12-12T18:11:10Z
identity: review-ops-20261212T181110-jay-flowers
tier: draft
as_of: "bump-bot@001bfa27748a8e2daa09e1546f98052734a7339f"
---

In UF PR-review flows, a reviewer subagent's working directory is the repo's main checkout, which may sit on the base branch (or main) while the PR head lives in a disposable review worktree (.uf/review-head) that is released after pre-flight — the PR's new files (e.g. gate/, openspec/changes/<name>/) then appear nowhere on disk. Before concluding a file is missing or reading "current" file state, locate the head: read .uf/review-head first, glob for the changed paths, and fall back to the caller-provided diff, which carries complete content for newly added files. Cross-check incumbent-behavior evidence against files that exist on the checked-out branch, since those are the versions the PR diffs against.
