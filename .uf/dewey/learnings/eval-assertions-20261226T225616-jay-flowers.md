---
tag: eval-assertions
author: jay-flowers
category: gotcha
created_at: 2026-12-26T22:56:16Z
identity: eval-assertions-20261226T225616-jay-flowers
tier: draft
as_of: "bump-bot@1f7dd9cbc53c7c0c64e826fca0b57ab0de41467d"
---

Mechanizing the per-fixture "reason pattern must not match its own evidence" eval check (bump-bot #270/#275, scripts/test-review.sh) works with three shell disciplines: extract each pattern with sed from assertions.yaml, grep it against the built evidence.md with `--` before the pattern so fixture-authored text can never be read as grep options, and treat grep exit >= 2 as a hard failure while exit 1 is the pass case (the #248 discipline). The residual gotcha: a sed extractor anchored to one exact YAML spelling — `{ pattern: '...', flags: i }` on a single line — silently skips patterns written any other way (double quotes, different or absent flags, folded YAML), and without a coverage assertion (extracted-pattern count vs. the file's declared `pattern:` count) the check can be silently disarmed by syntactic drift while its ok-line still claims every reason pattern was validated.
