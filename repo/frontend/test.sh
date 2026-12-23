#!/usr/bin/env bash
# Frontend checks: the storefront code and the shared order schema must be in place.
set -euo pipefail
test -s frontend/src/app.js
jq empty shared/schemas/order.json
echo "Frontend checks passed."
