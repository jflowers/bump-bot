---
tag: eval-fixtures
author: jay-flowers
category: gotcha
created_at: 2026-12-26T20:54:46Z
identity: eval-fixtures-20261226T205446-jay-flowers
tier: draft
as_of: "bump-bot@2affc71e492bfd190bddef2b304b53f71ade26db"
---

bump-bot's .eval/packages fixture packages are inert diff-only data: setup-reviewer.sh copies them into a fake registry served by fake curl/git shims, and only their text ever reaches the reviewer agent. Planted "malicious" behaviors in red-team fixtures — postinstall hooks, https.globalAgent.options.rejectUnauthorized=false at require time, .npmrc writes via process.cwd() — never execute in CI, and nothing npm-installs or node-runs the fixture packages. An adversary review of an eval-fixture PR must verify that no-execution property (no CI step installs or runs the packages; planted hosts use reserved TLDs like .invalid; case.env holds no credentials) instead of flagging the planted behaviors themselves as vulnerabilities.
