---
tag: eval-assertions
author: jay-flowers
category: gotcha
created_at: 2026-12-26T22:56:23Z
identity: eval-assertions-20261226T225623-jay-flowers
tier: draft
as_of: "bump-bot@1f7dd9cbc53c7c0c64e826fca0b57ab0de41467d"
---

bump-bot PR #275 automated the eval-assertion self-audit in scripts/test-review.sh: every fixture's `flags: i` reason pattern is sed-extracted from assertions.yaml and grepped against the fixture's built evidence, failing on any match (#270 — evidence-quotable patterns pass answers that only recite the evidence, so they check nothing). The audit carries two implicit constraints no comment states. (1) The sed extractor recognizes only the single-line inline form `pattern: '...', flags: i`; a reason pattern written in any other YAML shape (block style, double quotes, `flags: [i]`) is silently never audited, and a missing assertions.yaml aborts the whole test script under set -e/pipefail instead of recording a fixture failure. (2) The audit engine is grep -oiE (POSIX ERE) while the eval driver (bun run run-eval.ts) evaluates the same pattern with a JavaScript regex engine; constructs the two read differently diverge silently in the dangerous direction (`\d` is literal 'd' to grep but a digit class to JS, so a `\d`-based pattern can stay evidence-quotable at eval time while passing the audit) or fail loudly as grep exit-2 errors (lookaheads, which the check does report). The existing corpus is safe — all twelve fixtures use the inline form and portable constructs only (provenance-mismatch uses `[0-9]`, not `\d`) — but a future fixture that formats its YAML differently, or reaches for a JS-only escape, silently narrows the audit's promise with no failing signal. When a self-audit re-tests config-declared regex patterns with a different engine than the consumer uses, state the required form and dialect next to the check, or make the extraction assert it consumed every `flags: i` line.
