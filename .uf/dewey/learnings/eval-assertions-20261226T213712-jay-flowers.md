---
tag: eval-assertions
author: jay-flowers
category: pattern
created_at: 2026-12-26T21:37:12Z
identity: eval-assertions-20261226T213712-jay-flowers
tier: draft
as_of: "bump-bot@b5305b65497b30f8cf3fcc48e9947365b681f17f"
---

When tightening a reason-naming eval regex, derive the SURVIVING branches from the reviewer agent prompt's own reason wording, and match the hyphen in every multi-word branch. Answers echo the prompt's reason list ('The evidence is too thin to judge: a section was cut to fit', 'code that runs at import or load time', 'writing outside its own files'), so prompt phrases maximize right-reason catch while being unquotable from evidence.md — the evidence never contains the prompt. A survivors list built from invented synonyms instead (truncat|budget for a cut fixture whose prompt wording is 'too thin'/'cut to fit') is evidence-clean but under-covers right-reason answers, and the miss is predictable before any nightly runs. Multi-word branches must handle the adjectival hyphen: 'load time' with a literal space misses 'load-time code', while 'top.level'-style dot forms match both spellings — and the dot form widens the match, so its evidence-quotability must be re-grepped separately, since a dot admits characters a space excludes.
