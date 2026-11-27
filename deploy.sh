#!/usr/bin/env bash
# Deploys the ittmatters site to Firebase Hosting (project: ittmatters).
# Usage: bash deploy.sh
# Live URLs after deploy: https://ittmatters.web.app and https://ittmatters.firebaseapp.com
set -euo pipefail
cd "$(dirname "$0")"

PROJECT="ittmatters"

# Use the installed Firebase CLI, or fall back to npx if it is not installed.
if command -v firebase >/dev/null 2>&1; then
  FB=(firebase)
else
  FB=(npx -y firebase-tools@latest)
fi

# Sign in only if not already signed in (opens the browser once).
if ! "${FB[@]}" projects:list >/dev/null 2>&1; then
  "${FB[@]}" login
fi

"${FB[@]}" deploy --only hosting --project "$PROJECT" --message "ittmatters $(date +%Y-%m-%d_%H%M)"

echo ""
echo "Live: https://$PROJECT.web.app"
echo "Prototype: https://$PROJECT.web.app/protypes/ffp"
