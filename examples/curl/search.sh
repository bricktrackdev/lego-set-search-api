#!/usr/bin/env bash
# Search LEGO Sets – cURL example
# Usage: BRICKTRACK_API_KEY=your-key bash search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://www.bricktrack.dev/api/v1/search" \
  -H "Authorization: Bearer ${BRICKTRACK_API_KEY}" \
  --data-urlencode 'query=millennium falcon' \
  --data-urlencode marketplace=com
