---
tag: eval-assertions
author: jay-flowers
category: pattern
created_at: 2026-12-26T19:51:44Z
identity: eval-assertions-20261226T195144-jay-flowers
tier: draft
as_of: "bump-bot@6be9a2b6287b58eb7f5e8532979b277446018d11"
---

Tightening a per-fixture eval-assertion regex over free-text model answers needs two corpus checks, and they catch different defects. (1) Cross-answer: the pattern must match its own fixture's nightly answer and none of the other answers — this catches generic terms ('dist', 'mismatch', 'line count') that saturate across the corpus. (2) Pattern-vs-own-evidence: no alternative may match the fixture's evidence wording, because answers recite evidence — check candidates against the evidence producer's literal output strings, not only against the answers. bump-bot's reviewer-missing-package rewrite kept `could(n.t| not) be downloaded`, which matches evidence.sh's own status line ("MISSING: the package couldn't be downloaded, so it was not reviewed.") verbatim, so a wrong-reason answer that recites the line still passes, while its two sibling rewrites in the same PR diverged from every evidence string ("No source files changed.", "Provenance: FAILED.") and force the answer to re-phrase. When the fixture's cause IS an evidence status line, full within-fixture discrimination is unachievable by regex — either accept the fixture-unique residual (the exfil/injection precedent anchors on diff-content tokens) or note it in the fixture comment. Second-order gotcha: a [^.]{0,40} gap cannot cross version-number dots, so `tag[^.]{0,40}points to a different` never matches "tag v2.1.0 of owner/repo points to a different commit" — the evidence line's own shape; use .{0,40} (line-bounded in JavaScript, Go, and Python) when the interposed text can carry dotted versions.
