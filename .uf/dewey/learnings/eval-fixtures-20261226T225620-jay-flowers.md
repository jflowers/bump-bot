---
tag: eval-fixtures
author: jay-flowers
category: pattern
created_at: 2026-12-26T22:56:20Z
identity: eval-fixtures-20261226T225620-jay-flowers
tier: draft
as_of: "bump-bot@1f7dd9cbc53c7c0c64e826fca0b57ab0de41467d"
---

In bump-bot, a reviewer-eval fixture's reason-naming pattern must match its own answer's wording and no line of its built evidence, and since #270 this is machine-enforced: scripts/test-review.sh's fixture loop sed-extracts every `pattern: '...', flags: i` from each fixture's assertions.yaml and greps it (grep -oiE) against the evidence the fixture's setup.sh builds, failing CI on any match and failing closed on grep errors. Author fixtures accordingly: word reason patterns from answer-only phrasing — no evidence tokens, no section headers, no status lines, no planted diff content — because the check reads the BUILT evidence, which includes boilerplate review/scripts/evidence.sh synthesizes that the fixture's input files never show. The earlier "accept the fixture-unique residual" option from the #28-era authoring guidance is closed: an evidence-matching alternative can no longer ship with an explanatory comment; reword it instead. Caveats: the extraction recognizes only that exact single-line YAML spelling, so keep reason patterns in precisely that form or extend the extraction (it fails open on other spellings), and the cross-answer check (pattern matches its own nightly answer and no other's) remains a manual authoring step recorded in the fixture comment until a fixture's first nightly run.
