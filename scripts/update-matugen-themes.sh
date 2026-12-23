#!/usr/bin/env bash
# Merge the latest InioX/matugen-themes into this repo (git subtree).
# Local template edits are kept; overlapping changes show up as a normal merge
# conflict. Commit tracked changes first, git subtree refuses to run otherwise.
set -euo pipefail

cd "$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)"

git subtree pull \
  --prefix=.config/matugen/matugen-themes \
  https://github.com/InioX/matugen-themes.git main \
  --squash -m "Update matugen-themes from upstream"
