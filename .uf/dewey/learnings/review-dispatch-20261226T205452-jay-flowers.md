---
tag: review-dispatch
author: jay-flowers
category: gotcha
created_at: 2026-12-26T20:54:52Z
identity: review-dispatch-20261226T205452-jay-flowers
tier: draft
as_of: "bump-bot@2affc71e492bfd190bddef2b304b53f71ade26db"
---

When a manifest-delivered review prompt's changed-files list and its diff manifest disagree on a path — PR 271 showed `.eval/packages/setup-2.3.1-install-hook/package.json` in the changed-files list but `.eval/packages/setup-widget-2.3.1-install-hook/package.json` in the manifest — the manifest is the retrieval-validated authority. Retrieve the chunk with the manifest's chunk id and read the `diff --git` header before reporting a naming inconsistency: the mismatch was a rendering typo in the changed-files list, not repo content, and a naive finding would have named a directory that does not exist in the repository.
