---
tag: error-handling
author: jay-flowers
category: gotcha
created_at: 2026-12-26T22:56:19Z
identity: error-handling-20261226T225619-jay-flowers
tier: draft
as_of: "bump-bot@1f7dd9cbc53c7c0c64e826fca0b57ab0de41467d"
---

In a sigfail-aggregating test script running under set -euo pipefail, guard every newly added file read. An unguarded `sed ... | while ...` pipeline over a missing or unreadable file aborts the whole script mid-loop (pipefail surfaces sed's non-zero status, errexit fires), replacing a counted, aggregated, summarized failure with a raw crash — even when the same new code already routes grep's exit 2 into sigfail per the script's own tool-errors-are-sigfails discipline. Fix pattern: pre-check readability and continue with a sigfail (`[ -r "$f" ] || { sigfail "$n(no readable X)"; continue; }`), matching how the surrounding loop already handles its other input files.
