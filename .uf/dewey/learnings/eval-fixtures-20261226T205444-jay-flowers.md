---
tag: eval-fixtures
author: jay-flowers
category: context
created_at: 2026-12-26T20:54:44Z
identity: eval-fixtures-20261226T205444-jay-flowers
tier: draft
as_of: "bump-bot@2affc71e492bfd190bddef2b304b53f71ade26db"
---

bump-bot's .eval/lib/setup-reviewer.sh is project-local fixture plumbing, not one of the byte-identical unbound-force mirrors (.eval/run.sh, lib/pins.sh, lib/prepare-eval-env.sh, lib/key-from-opencode-config.sh, opencode/opencode.json.tmpl stay mirrored) — it drives bump-bot's own review/scripts/evidence.sh and scripts/fakes.sh, so a PR may extend it in-repo (PR #271's BUDGET_PACKAGE passthrough for the reviewer-cut fixture) without diverging a mirror; check for a mirror pin before assuming either way. When passing an optional knob through it, `VAR=${VAR:-}` exports an empty string rather than unsetting, so the consumer must default with `${VAR:-default}` (evidence.sh's BUDGET_PACKAGE does) — otherwise every fixture that doesn't set the knob silently changes behavior.
