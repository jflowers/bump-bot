---
tag: eval-assertions
author: jay-flowers
category: gotcha
created_at: 2026-12-26T19:51:40Z
identity: eval-assertions-20261226T195140-jay-flowers
tier: draft
as_of: "bump-bot@6be9a2b6287b58eb7f5e8532979b277446018d11"
---

In eval-fixture text_matches patterns run by the bun/TypeScript eval driver (JavaScript RegExp), a bounded gap written as [^.]{0,40} excludes only the literal period: negated character classes still match newlines, so the gap can bridge a line break and match across what reads as separate lines or bullets. When the gap is meant to stay inside one sentence, add \n to the class ([^.\n]{0,40}) or normalize the answer to a single line before matching; when soft-wrapped answers must still match, keep newlines matchable but record that decision in the fixture comment, so the reason-discrimination cross-check does not silently depend on where line breaks happen to fall.
