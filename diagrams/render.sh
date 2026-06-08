#!/bin/bash
# Regenerate the slide diagrams (img/*.png) from their Graphviz sources.
# Run from inside diagrams/.
set -e
declare -A names=(
  ["01-branch-concept.dot"]="branch-concept.png"
  ["02-commit-chain.dot"]="commit-chain.png"
  ["03-two-branches.dot"]="two-branches.png"
  ["04-local-remote.dot"]="local-remote.png"
  ["05-ssh-keys.dot"]="ssh-keys.png"
  ["06-merge.dot"]="merge.png"
  ["07-solo-workflow.dot"]="solo-workflow.png"
  ["08-collab-local-remote.dot"]="collab-local-remote.png"
  ["09-pr-approval.dot"]="pr-approval.png"
)
for src in "${!names[@]}"; do
  dot -Tpng -Gdpi=180 "$src" -o "../img/${names[$src]}"
  echo "rendered ${names[$src]}"
done
