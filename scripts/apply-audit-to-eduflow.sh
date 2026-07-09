#!/usr/bin/env bash
# Port git-hygiene audit (0904a6e) from eduflow-63qm into a local eduflow clone.
set -euo pipefail

AUDIT_COMMIT="0904a6e"
MIRROR_REMOTE="https://github.com/leyterhsmhtropetros1986-blip/eduflow-63qm.git"

if [[ ! -d .git ]]; then
  echo "Run this from your eduflow repository root." >&2
  exit 1
fi

echo "→ Fetching audit commit from eduflow-63qm..."
git fetch "$MIRROR_REMOTE" main

if git merge-base --is-ancestor "$AUDIT_COMMIT" HEAD 2>/dev/null; then
  echo "✓ Audit commit already on current branch."
  exit 0
fi

echo "→ Cherry-picking $AUDIT_COMMIT ..."
git cherry-pick "$AUDIT_COMMIT"

echo "✓ Done. Review with: git show HEAD"
echo "→ Push when ready: git push origin main"
