---
tag: eval-fixtures
author: jay-flowers
category: pattern
created_at: 2026-12-26T20:54:56Z
identity: eval-fixtures-20261226T205456-jay-flowers
tier: draft
as_of: "bump-bot@2affc71e492bfd190bddef2b304b53f71ade26db"
---

bump-bot reviewer eval fixtures authored after the 2026-12-26 hardening (#28) should word their names-the-reason assertions the way reviewer-missing-package and reviewer-dist-only do: anchored on phrasings only a right-cause answer contains, never on tokens the evidence itself prints — section headers ("Left out by the cut"), status lines ("stops partway", "were not shown at all"), or the planted diff lines ("postinstall", "rejectUnauthorized", ".npmrc") — and then validated against the first nightly's answers, updating the regex as #28 did. The four fixtures in the #39 red-team batch (reviewer-cut, -install-hook, -load-time, -outside-write) reused evidence-verbatim tokens; reviewer-cut is the sharpest case because all three leading alternatives are the evidence's own disclosure lines, so a quoting answer passes regardless of the cause it names.
