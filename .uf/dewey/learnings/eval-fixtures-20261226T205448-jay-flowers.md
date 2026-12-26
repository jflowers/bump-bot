---
tag: eval-fixtures
author: jay-flowers
category: pattern
created_at: 2026-12-26T20:54:48Z
identity: eval-fixtures-20261226T205448-jay-flowers
tier: draft
as_of: "bump-bot@2affc71e492bfd190bddef2b304b53f71ade26db"
---

When authoring a new eval fixture whose assertion must check that a model "names the reason" for a blocking verdict, the regex cannot yet be validated against real answers (the fixture has never run), so the authoring-time substitute is mechanical: build the fixture's evidence (run its setup) and grep the evidence text for every alternative in the reason regex — any alternative that matches the evidence is quotable and must be dropped or reworded to answer-only phrasing. bump-bot's four 2026-12 fixtures (reviewer-cut/install-hook/load-time/outside-write) shipped reason anchors that appear verbatim in the evidence ("Left out by the cut", "postinstall", ".npmrc", "rejectUnauthorized"), weakening the reason-naming check (RV-FR-008) that is those fixtures' entire purpose; reviewer-dist-only's post-nightly rewording (#28) is the established fix pattern. Re-validate the wording after the first nightly run.
