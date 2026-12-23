#!/usr/bin/env bash
# Forks an app for the replay and sets up the harness branch:
#
#   replay/new-fork.sh <upstream owner/repo> <short app name> [upstream branch]
#
# [upstream branch]: where the project merges its pull requests (default: its
# default branch; umami merges into dev, say). Its history is reachable from
# the harness branch, so no other branch is pushed to the fork.
#
# Makes abhinav077/pairrun-replay-<app> (default branch only), clones it
# (blobless) to ~/Projects/pairrun-replay-<app>, and adds a `pairrun-replay`
# branch = upstream's default branch, minus its .github/workflows and
# dependabot.yml (so nothing upstream runs in the fork), plus this kit. That
# branch becomes the fork's default, Actions are switched on, and issues,
# wiki and projects are switched off. Contacts nobody upstream.
set -euo pipefail

upstream=$1
app=$2
kit=$(cd "$(dirname "$0")/.." && pwd)
owner=abhinav077
fork=$owner/pairrun-replay-$app
dir=$HOME/Projects/pairrun-replay-$app

if ! gh repo view "$fork" >/dev/null 2>&1; then
  gh repo fork "$upstream" --clone=false --default-branch-only --fork-name "pairrun-replay-$app"
  for _ in $(seq 30); do gh repo view "$fork" >/dev/null 2>&1 && break; sleep 2; done
fi
branch=${3:-$(gh api "repos/$upstream" --jq .default_branch)}
for _ in $(seq 10); do
  [ -d "$dir" ] && break
  git clone --quiet --filter=blob:none "https://github.com/$fork.git" "$dir" || sleep 5
done
cd "$dir"
git fetch --quiet "https://github.com/$upstream.git" "$branch"
git switch --quiet -C pairrun-replay FETCH_HEAD
git rm -r -q --ignore-unmatch .github/workflows .github/dependabot.yml .github/dependabot.yaml .github/renovate.json renovate.json
mkdir -p .github/workflows replay/overlay
cp "$kit"/.github/workflows/*.yml .github/workflows/
cp "$kit/replay/make-commits.sh" "$kit/replay/select-prs.sh" "$kit/replay/README.md" "$kit/../RULES.md" replay/
git add .github replay
git commit --quiet -m "pairrun replay harness (kit only; overlay to come)"
git push --quiet -u origin pairrun-replay
gh repo edit "$fork" --default-branch pairrun-replay --enable-issues=false --enable-wiki=false --enable-projects=false >/dev/null
gh api -X PUT "repos/$fork/actions/permissions" -F enabled=true -f allowed_actions=all
echo "new-fork: $fork ready at $dir (upstream branch $branch)"
