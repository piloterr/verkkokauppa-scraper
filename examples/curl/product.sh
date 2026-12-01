#!/usr/bin/env bash
# Verkkokauppa Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/verkkokauppa/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.verkkokauppa.com/fi/product/986497/Sony-WH-1000XM6-vastamelukuulokkeet-musta
