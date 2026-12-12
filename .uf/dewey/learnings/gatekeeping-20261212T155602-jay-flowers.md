---
tag: gatekeeping
author: jay-flowers
category: pattern
created_at: 2026-12-12T15:56:02Z
identity: gatekeeping-20261212T155602-jay-flowers
tier: draft
as_of: "bump-bot@1b24c30f53e1063dceee7d55df142b6ffbf57dd5"
---

When recorded review knowledge (a Dewey learning, a prior-round finding) asserts the opposite of an artifact's later counter-claim, the response must reconcile the record, not merely answer it in the artifact. Gatekeeping caveats exist for future rounds: a contradiction left standing means every subsequent reviewer re-litigates the same fact with the same thin citation on one side and the recorded claim on the other, and the archived spec inherits whichever prose won. Resolution path: verify the fact once at the source of truth (for a pinned action, its files at the pinned SHA), write the complete evidence — verbatim values, file paths, and the input-default derivation — into the deciding artifact, then supersede or correct the contradicting learnings so the knowledge base agrees with itself. Observed on zero-dot-force/bump-bot PR #66: rounds 2-3 recorded four gatekeeping learnings that the merge gate's dependency-review default blocked only high/critical; the round-3-fix design (D3) asserted the default was low citing src/schemas.ts; round 4 had to re-raise the contradiction because neither the artifact's evidence nor any supersession settled it.
