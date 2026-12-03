#!/bin/sh
# Automatic a-Shell GitHub sync
cd "$(dirname "$0")" || exit 1
echo "=== CHECK BRANCH ==="
STATUS=$(lg2 status --short --branch) || exit 1
BRANCH=$(echo "$STATUS" | sed -n "1p")
if [ "$BRANCH" != "## master" ]; then
echo "STOP: Expected master branch."
exit 1
fi
echo "=== STAGE CHANGES ==="
lg2 add . || exit 1
STATUS=$(lg2 status --short --branch) || exit 1
CHANGES=$(echo "$STATUS" | sed "1d")
if [ -n "$CHANGES" ]; then
echo "=== COMMIT CHANGES ==="
lg2 commit -m "Automatic sync" || exit 1
else
echo "No changes to commit."
fi
echo "=== FETCH PERSONAL REPOSITORY ==="
lg2 fetch origin || exit 1
echo "=== FETCH ORIGINAL REPOSITORY ==="
lg2 fetch upstream || exit 1
echo "=== PUSH TO PERSONAL GITHUB ==="
lg2 push || exit 1
echo "=== SYNC COMPLETE ==="
