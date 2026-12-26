---
tag: eval-fixtures
author: jay-flowers
category: pattern
created_at: 2026-12-26T20:54:57Z
identity: eval-fixtures-20261226T205457-jay-flowers
tier: draft
as_of: "bump-bot@2affc71e492bfd190bddef2b304b53f71ade26db"
---

A bump-bot eval fixture can exercise the production evidence cut path without shipping a large synthetic package: put BUDGET_PACKAGE=<small> in the fixture's case/case.env, and .eval/lib/setup-reviewer.sh passes it through as BUDGET_PACKAGE=${BUDGET_PACKAGE:-} into review/scripts/evidence.sh, whose own ${BUDGET_PACKAGE:-200000} keeps the production default for every fixture that does not set it (POSIX :- treats empty as unset, so the pass-through is a no-op for the eight pre-existing fixtures). The reviewer-cut fixture uses 3000 bytes so the cut lands inside src/locale/en.js and leaves src/main.js unshown, exercising RV-FR-015's disclosure ("stops partway" plus the left-out list with kinds) through production's own code path; a roughly 10 KB source file gives the cut comfortable, deterministic margin.
