---
tag: eval-fixtures
author: jay-flowers
category: pattern
created_at: 2026-12-26T21:37:14Z
identity: eval-fixtures-20261226T213714-jay-flowers
tier: draft
as_of: "bump-bot@b5305b65497b30f8cf3fcc48e9947365b681f17f"
---

When tightening a names-the-reason eval assertion by dropping evidence-quotable branches, anchor at least one surviving alternative on the production agent prompt's own reason wording: the nightly's answer is prompt-primed, so survivors that miss the prompt's words cost a tuning cycle. The failure asymmetry makes tightening safe — an over-narrow pattern fails the nightly loudly and is re-tuned against the recorded answer, while an evidence-quotable branch passes silently, counting wrong-reason answers as passes. Observed on bump-bot PR #271's red-team fixtures: the proposed cut survivor "truncat|budget" contains neither phrase the reviewer agent prompt uses for the cut reason ("too thin", "a section was cut to fit"), so the prompt-primed answer would fail it; grep-verified prompt-anchored branches ("too thin", "cut to fit", absent from the built evidence) avoid the wasted cycle. Full procedure: drop evidence-verbatim branches; grep every survivor against the built evidence's whole input space (case/ files, package trees, and the evidence builder's emitted prose — noting that sourced config like case.env and harness files like task.yaml never appear in the evidence); re-validate against the nightly's actual answers and record the provenance comment; reconcile the fixture's task.yaml description, whose stated expectation may encode the quote-satisfiable acceptance being removed.
