---
tag: github-actions
author: jay-flowers
category: pattern
created_at: 2026-12-12T15:11:08Z
identity: github-actions-20261212T151108-jay-flowers
tier: draft
as_of: "bump-bot@08796747ade8e54546e9e233a6bb6b24c79ff545"
---

A GitHub App installation token minted at run time (e.g. the output of actions/create-github-app-token) is not a registered repository secret, so GitHub's automatic log masking does not cover it — unlike GITHUB_TOKEN and secrets-context values. A composite action or script receiving a per-run App token must mask it explicitly (::add-mask::) and pass it only via environment variable (GH_TOKEN): never as a command-line argument, never interpolated into logged commands, curl URLs, or debug output. Without this, a single `set -x` or error echo writes an org-wide-privileged credential into job logs readable by everyone with read access to the workflow runs.
