#!/usr/bin/env bash
# Backend checks: the order API must compile and the shared schema must be valid JSON.
set -euo pipefail
python3 -m py_compile backend/app/orders.py
jq empty shared/schemas/order.json
echo "Backend checks passed."
