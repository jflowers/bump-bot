---
tag: eval-assertions
author: jay-flowers
category: gotcha
created_at: 2026-12-26T22:56:24Z
identity: eval-assertions-20261226T225624-jay-flowers
tier: draft
as_of: "bump-bot@1f7dd9cbc53c7c0c64e826fca0b57ab0de41467d"
---

When an eval assertion must check that an answer "names the reason", the recitable corpus is everything the answering model sees — the fixture's built evidence AND the static prompt boilerplate (agent persona, command body). bump-bot's #270 ratchet (scripts/test-review.sh) mechanically enforces only the evidence leg: it greps each fixture's flags-i patterns against its own evidence.md. But the reviewer persona's request-changes criteria are the natural vocabulary of reason patterns, so branches like 'renam', 'obfuscat', 'package diff[^.]{0,40}missing', and the 'prompt-injection' category slug appear verbatim in bump-bot-reviewer.md and are recitable by every fixture's answer with zero engagement with the planted signal. The fix pattern that avoids both legs is characterization vocabulary — reviewer-exfil's rewrite ('exfiltrat|(entire|whole|full) process(\.env| environment)|all environment variables') matches neither the evidence nor the persona. When hardening or authoring reason patterns: grep the built evidence (the ratchet does), also eyeball the persona/command text for each branch, prefer characterization words over criteria words, and record any accepted persona-overlap residual the way PRs record cross-answer residuals.
