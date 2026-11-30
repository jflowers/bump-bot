#!/usr/bin/env bash
# Runs merge-gate.yml's select, facts, repo and apply steps (read out with
# yq, so the workflow stays the only copy) against a fake gh that answers
# `gh api <path> [--jq expr]` from fixture JSON and logs `gh pr` calls.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
wf=$here/../.github/workflows/merge-gate.yml
step() { yq ".jobs.$1.steps[] | select(.id == \"$2\") | .run" "$wf"; }
select_run=$(step select select)
facts_run=$(step gate facts)
repo_run=$(step gate repo)
apply_run=$(step gate apply)
for s in "$select_run" "$facts_run" "$repo_run" "$apply_run"; do
  [ -n "$s" ] && [ "$s" != null ] || { echo "a step is missing from $wf"; exit 1; }
done

t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
mkdir -p "$t/bin" "$t/api"
fails=0
ok() { echo "ok   $1"; }
fail() { echo "FAIL $1"; sed 's/^/     /' "$t/out"; fails=$((fails + 1)); }

cat >"$t/bin/gh" <<'EOF'
#!/usr/bin/env bash
# gh api <path> [--paginate] [--jq expr] | gh pr <anything> (logged)
if [ "$1" = pr ]; then echo "gh $*" >>"$FAKE_API/calls"; exit 0; fi
[ "$1" = api ] || { echo "fake gh: $*" >&2; exit 1; }
shift
path="" jq_expr="."
while (($#)); do
  case $1 in
    --jq) jq_expr=$2; shift ;;
    --paginate) ;;
    *) path=$1 ;;
  esac
  shift
done
f=$FAKE_API/$(echo "$path" | tr '/?&=' '____').json
[ -f "$f" ] || { echo "HTTP 404: $path" >&2; exit 1; }
jq -r "$jq_expr" "$f"
EOF
chmod +x "$t/bin/gh"
export PATH=$t/bin:$PATH FAKE_API=$t/api

api() { cat >"$t/api/$(echo "$1" | tr '/?&=' '____').json"; }
calls() { cat "$t/api/calls" 2>/dev/null || true; }

# --- fixtures ---------------------------------------------------------------
HEAD=aaaa1111 OLD=bbbb2222
NOW=$(jq -n '"2026-12-01T00:00:00Z" | fromdateiso8601')
export NOW

# pr [age days] [head ref] [author] [head repo] [auto-merge enabled by]
pr() {
  jq -n --arg created "$(jq -rn --argjson s "$((NOW - ${1:-30} * 86400))" '$s | todateiso8601')" \
    --arg ref "${2:-dependabot/go_modules/golang.org/x/net-0.40.0}" --arg user "${3:-dependabot[bot]}" \
    --arg repo "${4:-o/r}" --arg auto "${5:-}" --arg head "$HEAD" '{
      user: {login: $user}, state: "open", created_at: $created, html_url: "https://github.com/o/r/pull/7",
      head: {sha: $head, ref: $ref, repo: {full_name: $repo}}, base: {sha: "cccc", ref: "main"},
      auto_merge: (if $auto == "" then null else {enabled_by: {login: $auto}} end)}' | api repos/o/r/pulls/7
}
# commit <update types...>: one Dependabot commit, verified, on HEAD
commit() {
  local meta="" ty
  for ty in "$@"; do
    meta+="- dependency-name: dep-$ty
  dependency-version: 1.0.0
  dependency-type: direct:production
  update-type: version-update:semver-$ty
"
  done
  jq -n --arg head "$HEAD" --arg msg "bump things

---
updated-dependencies:
$meta...

Signed-off-by: dependabot[bot] <support@github.com>" \
    '[{sha: $head, author: {login: "dependabot[bot]"}, commit: {message: $msg, verification: {verified: true}}}]' |
    api "repos/o/r/pulls/7/commits?per_page=100"
}
# reviews <login:STATE:sha>...
reviews() {
  jq -n '[$ARGS.positional[] | split(":") | {user: {login: .[0]}, state: .[1], commit_id: .[2]}]' --args "$@" |
    api "repos/o/r/pulls/7/reviews?per_page=100"
}
happy() { pr; commit minor; reviews "bump-bot[bot]:APPROVED:$HEAD"; }

# --- select -----------------------------------------------------------------
sel() { # <event> [event json] -> prs
  : >"$t/o"
  echo "${2:-{\}}" >"$t/event.json"
  EVENT=$1 REPO=o/r GITHUB_EVENT_PATH=$t/event.json GITHUB_OUTPUT=$t/o bash -c "$select_run" >"$t/out" 2>&1
  sed -n 's/^prs=//p' "$t/o"
}
check_sel() { if [ "$1" = "$2" ]; then ok "select: $3"; else fail "select: $3 (got $1)"; fi; }
check_sel "$(sel pull_request_review '{"pull_request": {"number": 7, "user": {"login": "dependabot[bot]"}}}')" "[7]" "a review on Dependabot's PR"
check_sel "$(sel pull_request '{"pull_request": {"number": 8, "user": {"login": "someone"}}}')" "[]" "a person's PR is never touched"
jq -n '[{number: 1, user: {login: "dependabot[bot]"}}, {number: 2, user: {login: "someone"}}, {number: 3, user: {login: "dependabot[bot]"}}]' |
  api "repos/o/r/pulls?state=open&per_page=100"
check_sel "$(sel schedule)" "[1,3]" "a sweep finds every open Dependabot PR"

# --- facts ------------------------------------------------------------------
facts() { # [cooldowns] [breaker] -> "want" or "skip", reasons in $t/o
  : >"$t/o"
  REPO=o/r PR=7 REVIEWER="bump-bot[bot]" COOLDOWNS=${1:-"patch=3 minor=7 major=14 github_actions=14"} \
    BREAKER=${2:-off} GITHUB_OUTPUT=$t/o bash -c "$facts_run" >"$t/out" 2>&1 || return 1
  if grep -q '^skip=true' "$t/o"; then echo skip; else sed -n 's/^want=//p' "$t/o"; fi
}
check() { # <want> <reason substring or -> <label> [facts args...]
  local want=$1 why=$2 label=$3 got
  shift 3
  got=$(facts "$@") || { fail "facts: $label (errored)"; return; }
  if [ "$got" = "$want" ] && { [ "$why" = - ] || grep -q -- "$why" "$t/o"; }; then
    ok "facts: $label"
  else
    fail "facts: $label (got $got)"
  fi
}

happy
check on - "minor, past its cooldown, approved on the head SHA"
if grep -q '^base_ref=main$' "$t/o"; then ok "facts: outputs the base branch"; else fail "facts: outputs the base branch"; fi

pr 30 dependabot/go_modules/x "someone"
check skip - "a person's PR is skipped"
pr 30 dependabot/go_modules/x "dependabot[bot]" "fork/r"
check skip - "a branch in another repo is skipped"

happy
jq '.[0].author.login = "someone"' "$t/api/repos_o_r_pulls_7_commits_per_page_100.json" | api "repos/o/r/pulls/7/commits?per_page=100"
check off "aren't Dependabot's own" "a person's commit on the branch"
happy
jq '.[0].commit.verification.verified = false' "$t/api/repos_o_r_pulls_7_commits_per_page_100.json" | api "repos/o/r/pulls/7/commits?per_page=100"
check off "aren't Dependabot's own" "an unverified commit"

happy
jq '.[0].commit.message = "no metadata here"' "$t/api/repos_o_r_pulls_7_commits_per_page_100.json" | api "repos/o/r/pulls/7/commits?per_page=100"
check off "update type unknown" "no Dependabot metadata"
happy
commit patch major
pr 10
check off "of 14d for major" "a group takes its highest update type"
happy
commit patch digest
check off "update type unknown" "an unknown type in a group"

happy
pr 5
check off "cooldown: open 120h of 7d for minor" "inside the cooldown"
pr 10 dependabot/github_actions/actions/checkout-5
check off "of 14d for minor in github_actions" "an ecosystem's longer cooldown wins"
pr 15 dependabot/github_actions/actions/checkout-5
check on - "past the ecosystem's cooldown"
pr 4 dependabot/go_modules/x
commit patch
check on - "patch past its 3 days"
commit major
check off "major updates never merge" "an update type with no cooldown" "patch=3 minor=7"

happy
reviews
check off "no review from bump-bot" "no review"
reviews "someone:APPROVED:$HEAD"
check off "no review from bump-bot" "approved by someone else"
reviews "bump-bot[bot]:APPROVED:$OLD"
check off "approved an older commit" "an approval of an older commit"
reviews "bump-bot[bot]:APPROVED:$HEAD" "bump-bot[bot]:CHANGES_REQUESTED:$HEAD"
check off "latest review is CHANGES_REQUESTED" "a later request for changes"
reviews "bump-bot[bot]:APPROVED:$HEAD" "bump-bot[bot]:COMMENTED:$HEAD"
check on - "a later comment doesn't undo the approval"
reviews "bump-bot[bot]:APPROVED:$HEAD" "bump-bot[bot]:DISMISSED:$HEAD"
check off "latest review is DISMISSED" "a dismissed approval"

happy
check off "circuit breaker is 'on'" "the breaker stops merges" "patch=3 minor=7" on
pr 1
reviews
check off "no review.*circuit breaker" "every reason is reported" "patch=3 minor=7" on

if facts "minor=seven" >/dev/null; then fail "facts: rejects bad cooldowns"; else ok "facts: rejects bad cooldowns"; fi

# --- repo -------------------------------------------------------------------
repo() { REPO=o/r BASE=main METHOD=${1:-rebase} bash -c "$repo_run" >"$t/out" 2>&1; }
settings() { echo "{\"allow_auto_merge\": $1, \"allow_rebase_merge\": $2, \"allow_squash_merge\": true}" | api repos/o/r; }
ruleset_checks() {
  jq -n --argjson n "$1" '[{type: "deletion"}] + if $n > 0 then [{type: "required_status_checks",
    parameters: {required_status_checks: [range($n) | {context: "c\(.)"}]}}] else [] end' | api repos/o/r/rules/branches/main
}
classic_checks() {
  jq -n --argjson n "$1" 'if $n > 0 then {protection: {required_status_checks: {contexts: [range($n) | "k\(.)"]}}}
    else {protection: {enabled: false}} end' | api repos/o/r/branches/main
}
settings true true; ruleset_checks 1; classic_checks 0
if repo && grep -q "requires 1 check" "$t/out"; then ok "repo: a ruleset check passes"; else fail "repo: a ruleset check passes"; fi
ruleset_checks 0; classic_checks 2
if repo && grep -q "requires 2 check" "$t/out"; then ok "repo: classic protection passes"; else fail "repo: classic protection passes"; fi
ruleset_checks 0; classic_checks 0
if ! repo && grep -q "merge before CI" "$t/out"; then ok "repo: no required checks fails"; else fail "repo: no required checks fails"; fi
settings false true; ruleset_checks 1
if ! repo && grep -q "auto-merge is off" "$t/out"; then ok "repo: auto-merge off fails"; else fail "repo: auto-merge off fails"; fi
settings true false
if ! repo && grep -q "rebase merges are off" "$t/out"; then ok "repo: rebase off fails"; else fail "repo: rebase off fails"; fi
if repo squash; then ok "repo: squash allowed when rebase is off"; else fail "repo: squash allowed when rebase is off"; fi
if ! repo fastforward && grep -q "merge_method must be" "$t/out"; then ok "repo: a bad method fails"; else fail "repo: a bad method fails"; fi

# --- apply ------------------------------------------------------------------
apply() { # <want> <auto_by> [repo outcome] [review outcome] -> gh pr calls
  rm -f "$t/api/calls"
  URL=https://github.com/o/r/pull/7 HEAD_SHA=$HEAD AUTO_BY=$2 WANT=$1 WHY="a reason" \
    REPO_OK=${3:-success} REVIEW_OK=${4:-success} METHOD=rebase bash -c "$apply_run" >"$t/out" 2>&1
  calls
}
check_apply() { if [ "$1" = "$2" ]; then ok "apply: $3"; else fail "apply: $3 (got '$1')"; fi; }
check_apply "$(apply on "")" "gh pr merge --auto --rebase --match-head-commit $HEAD https://github.com/o/r/pull/7" "turns auto-merge on, pinned to the head SHA"
check_apply "$(apply on "github-actions[bot]")" "" "leaves auto-merge that's already on"
check_apply "$(apply off "github-actions[bot]")" "gh pr merge --disable-auto https://github.com/o/r/pull/7" "turns its own auto-merge off"
check_apply "$(apply off "someone")" "" "leaves a person's auto-merge alone"
check_apply "$(apply off "")" "" "nothing to do when off and off"
check_apply "$(apply on "" success failure)" "" "a failed dependency review keeps it off"
check_apply "$(apply on "github-actions[bot]" failure)" "gh pr merge --disable-auto https://github.com/o/r/pull/7" "a failed repo check turns it off"

if [ "$fails" -gt 0 ]; then
  echo "$fails failure(s)"
  exit 1
fi
echo "all passed"
