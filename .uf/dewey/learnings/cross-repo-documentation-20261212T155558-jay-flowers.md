---
tag: cross-repo-documentation
author: jay-flowers
category: pattern
created_at: 2026-12-12T15:55:58Z
identity: cross-repo-documentation-20261212T155558-jay-flowers
tier: draft
as_of: "bump-bot@1b24c30f53e1063dceee7d55df142b6ffbf57dd5"
---

Closure record for bump-bot's gate-app-token change (zero-dot-force/bump-bot#66), extending learning/cross-repo-documentation-20261212T151114: at head bc09484 (round-4 review, 2026-12-12) both content-pipeline defects recorded at head ab93d7d are cured, so reviewers holding those learnings must check the current diff before re-flagging. (1) The open-what-exists defect (tracked as bump-bot#106) is cured in all three places: the proposal's Impact bullet, tasks.md 3.2, and the Cross-Repo Documentation alignment entry now cite the filed trackers with no open/create verb, in the canonical phrasing "Keep unbound-force/website#660 (docs), #661 (blog) and #662 (tutorial) current with what this change ships, and link the implementing PRs from #660 before they merge". (2) The orphaned observable of learning/documentation-20261211T214716 is cured: the undeleted-head-branch effect now appears in both docs enumerations (task 3.1 "the push-workflow gap and the undeleted head branch with GITHUB_TOKEN" and the proposal's website Impact bullet). Trackers #660/#661/#662 verified OPEN on 2026-12-12 (opened 2026-12-11, before any implementing PR merge), and fresh keyword searches ("gate-app-token", "merge gate") over unbound-force/website confirm no duplicate trackers exist for this change. Portable mechanics: (a) once a per-change tracker exists anywhere, the artifacts' obligation converts verbatim to keep-current-plus-link phrasing — task 3.2's shape at bc09484 is the modeled fix; (b) when a fix loop cures a defect signature a stored learning records, store a closure record naming the cure head SHA, so a later round searching learnings finds the closure first and checks the current diff before re-flagging.
