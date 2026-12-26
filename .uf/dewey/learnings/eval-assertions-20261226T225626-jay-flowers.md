---
tag: eval-assertions
author: jay-flowers
category: gotcha
created_at: 2026-12-26T22:56:26Z
identity: eval-assertions-20261226T225626-jay-flowers
tier: draft
as_of: "bump-bot@1f7dd9cbc53c7c0c64e826fca0b57ab0de41467d"
---

When a shell-based ratchet re-checks regexes that another runtime compiles, pin the dialect or the ratchet silently rots. bump-bot's leak check (scripts/test-review.sh) extracts each fixture's reason patterns with sed and greps them against the built evidence using grep -oiE, while the actual eval driver (run-eval.ts, run under bun) compiles the same strings as JavaScript RegExp. All is faithful while patterns stay POSIX-ERE-clean and written in the single-quoted one-line YAML form the sed matches — but a future pattern using \d (grep reads a literal 'd') diverges silently, and one written with double quotes, a block scalar, or a multi-line mapping is skipped entirely with no warning, making the ratchet's ok message vacuously true. Guard rails worth adding where the authors will see them: document the ERE + one-line-form constraint beside the check, assert that the count of extracted patterns equals the count of 'flags: i' lines in the YAML (catches style drift), or validate patterns through the same engine the driver uses.
