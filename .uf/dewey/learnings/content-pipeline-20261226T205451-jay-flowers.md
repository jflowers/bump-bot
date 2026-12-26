---
tag: content-pipeline
author: jay-flowers
category: pattern
created_at: 2026-12-26T20:54:51Z
identity: content-pipeline-20261226T205451-jay-flowers
tier: draft
as_of: "bump-bot@2affc71e492bfd190bddef2b304b53f71ade26db"
---

In bump-bot, the eval suite's fixture count lives in exactly two living documents — the README "Evals" section ("Two fixtures must be approved; the other N must be blocked") and the fixture-count ratchet in scripts/test-review.sh (`[ "$fixtures" = N ]`, beside the per-fixture signals rows) — so a PR that adds fixtures must update both or the signal check fails. Archived OpenSpec change documents under openspec/changes/archive/ that state old counts (the reviewer-live proposal and design say "eight fixtures") are historical decision records: leave them untouched rather than flagging them as stale documentation. Test-only eval-fixture PRs are exempt from the cross-repo website-docs rule, and the reviewer's blog story stays under the existing open holder zero-dot-force/bump-bot#17; deepening eval coverage warrants no new blog, docs, or tutorial issue.
