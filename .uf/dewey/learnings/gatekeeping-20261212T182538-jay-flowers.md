---
tag: gatekeeping
author: jay-flowers
category: gotcha
created_at: 2026-12-12T18:25:38Z
identity: gatekeeping-20261212T182538-jay-flowers
tier: draft
as_of: "bump-bot@001bfa27748a8e2daa09e1546f98052734a7339f"
---

When a correction learning supersedes contaminated records, sweep the knowledge base for EVERY learning that touches the corrected claim — not just those asserting the wrong value. The reviewer-authored learning that challenged the original derivation (e.g., "cite the action.yml default, not the schema default") can itself carry a blanket mechanism rule the correction falsifies in its own case: for a defaultless action input, the runner passes an empty value, the action's code maps it to undefined, and the schema's zod .default() IS the effective value. Leave that learning current and the next review round's Step-0 lookup returns a top-ranked contradiction against the merged fix, re-opening a settled question. Complete the successor's forward supersedes links too: backward superseded_by links drive ranking, but a reader of the correction alone sees only forward links, and single-valued supersedes fields often hold one of N targets — enumerate the corrected identities in the correction body when the field cannot hold them all, so the correction is self-describing without a reverse lookup or a design document outside the knowledge base.
