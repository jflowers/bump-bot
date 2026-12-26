---
tag: eval-assertions
author: jay-flowers
category: gotcha
created_at: 2026-12-26T22:56:18Z
identity: eval-assertions-20261226T225618-jay-flowers
tier: draft
as_of: "bump-bot@1f7dd9cbc53c7c0c64e826fca0b57ab0de41467d"
---

A CI guard that re-implements an external matcher must assert its own extraction completeness, or it enforces nothing for the inputs added later. bump-bot's #270 guard (scripts/test-review.sh) extracts reason regexes from assertions.yaml with a rigid sed (pattern: '…', flags: i on one line, no apostrophes) and probes with grep -oiE; a future reason pattern in any other YAML form (shorthand string entry, different flags formatting, multi-line flow mapping, embedded apostrophe) is silently never checked, and syntax where POSIX ERE diverges from the driver's engine (\d is a literal 'd' in ERE but a digit class in JS-style engines; lazy quantifiers and lookarounds do not exist in ERE) is mis-modeled in both directions. Fix pattern: count the matcher's text_matches entries per fixture, compare against the extracted set, and sigfail on any un-extracted entry (allowlisting the deliberately structural shorthand entries such as verdict/persona), or pin the required authored form where fixtures are written.
