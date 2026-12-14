#!/bin/bash
# Lists source files cited in the state model that changed on the remote since it was built.
# Read-only: uses the GitHub compare API, never fetches or changes local clones.
PAGE="$(dirname "$0")/../domains/atlas/second-brain/context/state-model.md"
cited=$(grep -oE '[A-Za-z0-9_]+\.(java|ts|kt|py)' "$PAGE" | sort -u)
grep -E '^\| [a-z0-9.-]+ \| [0-9a-f]{40} ' "$PAGE" | while IFS='|' read -r _ repo sha _; do
  repo=$(echo $repo); sha=$(echo $sha)
  changed=$(gh api "repos/evercompliant/$repo/compare/$sha...HEAD" --jq '.files[].filename' 2>/dev/null)
  if [ $? -ne 0 ]; then echo "$repo: compare failed"; continue; fi
  ahead=$(gh api "repos/evercompliant/$repo/compare/$sha...HEAD" --jq '.ahead_by')
  hits=$(for f in $cited; do echo "$changed" | grep "/$f$"; done)
  if [ -z "$hits" ]; then echo "$repo: $ahead new commits, no cited file changed"; else echo "$repo: $ahead new commits, cited files changed:"; echo "$hits" | sed 's/^/  /'; fi
done
