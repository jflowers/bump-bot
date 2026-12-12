---
tag: refactoring
author: jay-flowers
category: gotcha
created_at: 2026-12-12T15:11:11Z
identity: refactoring-20261212T151111-jay-flowers
tier: draft
as_of: "bump-bot@08796747ade8e54546e9e233a6bb6b24c79ff545"
---

Before porting inline workflow script steps into standalone scripts, inventory every test that enforces a cross-file contract by grepping the workflow's file path. bump-bot's scripts/test-review.sh asserts that review/scripts/evidence.sh parses Dependabot metadata with lines identical to the merge gate's, locating the gate side by grepping .github/workflows/merge-gate.yml (scripts/test-review.sh:135-140); the contract is documented only in a comment inside the workflow itself ('keep them identical (scripts/test-review.sh checks)'). Moving those lines into a gate/scripts/ composite action (the gate-app-token change) empties the grep and fails the reviewer's own suite the moment merge-gate.yml becomes a wrapper — and neither the design nor the tasks of that change mentioned the coupling. General rule: a keep-identical contract is a hidden dependency of BOTH files it spans. When one side moves, re-point the enforcing test in the same task — or collapse the contract by extracting the shared lines into one sourced helper — and migrate the contract comment with the code, recording the choice in the design.
