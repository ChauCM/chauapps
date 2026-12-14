#!/bin/bash
# Build, then publish dist/ to Cloudflare (wrangler.jsonc). Firestore rules for comments still deploy to
# Firebase: firebase deploy --only firestore:rules
set -e
npm run build
npx -y wrangler@latest deploy
