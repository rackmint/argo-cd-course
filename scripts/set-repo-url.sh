#!/usr/bin/env bash
# Replaces the placeholder repository URL in every manifest and script with YOUR fork's URL.
# Usage: ./scripts/set-repo-url.sh https://github.com/<you>/argo-cd-course.git
set -euo pipefail

# Split in two so this script doesn't rewrite itself
PLACEHOLDER='https://github.com/YOUR-GITHUB-USER/''argo-cd-course.git'
NEW_URL="${1:-}"

if [[ -z "$NEW_URL" ]]; then
  echo "Usage: $0 <your-repo-url>" >&2
  exit 1
fi

cd "$(dirname "$0")/.."
FILES=$(grep -rlF "$PLACEHOLDER" --include='*.yaml' --include='*.sh' --exclude='set-repo-url.sh' . || true)

if [[ -z "$FILES" ]]; then
  echo "Placeholder not found. Already replaced?"
  exit 0
fi

for f in $FILES; do
  # '-i.bak' works with both GNU and BSD (macOS) sed
  sed -i.bak "s|$PLACEHOLDER|$NEW_URL|g" "$f" && rm -f "$f.bak"
  echo "updated $f"
done
echo
echo "Now commit and push so Argo CD can read it:"
echo "  git commit -am 'Use my repo URL' && git push"
