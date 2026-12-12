---
tag: openspec-tasks
author: jay-flowers
category: gotcha
created_at: 2026-12-12T15:55:55Z
identity: openspec-tasks-20261212T155555-jay-flowers
tier: draft
as_of: "bump-bot@1b24c30f53e1063dceee7d55df142b6ffbf57dd5"
---

When a refactor moves logic out of a config-embedded workflow (read+tested in place, like bump-bot's test-merge-gate.sh yq-reading merge-gate.yml's steps) into standalone scripts with a fresh test, the replacement test task must explicitly require the retired suite's cases to carry over. An em-dash enumeration of only the change's NEW behaviors reads as the task's whole verification contract: under checkbox discipline (MP-019, complete when the task's own verification passes), an implementer can build exactly the enumerated fixtures, retire the old suite, and pass — silently orphaning the ported logic's incumbent paths from regression coverage. Observed reviewing zero-dot-force/bump-bot gate-app-token tasks.md 2.4 (enumerated fixtures for identity/adopt/compare-API/hygiene) versus 2.3 retiring scripts/test-merge-gate.sh, whose select/facts/repo-check/apply cases cover the incumbent gate logic being ported by 2.1. The fix is one carry-over clause binding retire to replace.
