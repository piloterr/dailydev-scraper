#!/usr/bin/env bash
# daily.dev Post API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./post.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/dailydev/post" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=G9eaUKjmn
