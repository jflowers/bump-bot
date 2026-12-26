---
tag: eval-assertions
author: jay-flowers
category: gotcha
created_at: 2026-12-26T19:51:42Z
identity: eval-assertions-20261226T195142-jay-flowers
tier: draft
as_of: "bump-bot@6be9a2b6287b58eb7f5e8532979b277446018d11"
---

A bump-bot eval fixture's reason-naming pattern must be checked against the evidence the production builder EMITS, not only the fixture's case/ inputs and the recorded nightly answers. review/scripts/evidence.sh synthesizes boilerplate the fixture directory never shows — e.g. "MISSING: the package couldn't be downloaded, so it was not reviewed." — and a branch like `could(n.t| not) be downloaded` matches it verbatim, so any blocking answer that quotes the status line passes the "names the reason" assertion whatever its actual reason. When authoring or widening a pattern, run the fixture setup (or read evidence.sh's echo lines) and read the built evidence.md; drop branches that match emitted evidence verbatim, and prefer branches anchored on the reviewer agent prompt's own reason wording ("the package diff is missing"), which no evidence line quotes.
