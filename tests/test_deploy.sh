#!/bin/bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Running deployment tests..."

bash -n "$PROJECT_DIR/scripts/deploy.sh"

bash "$PROJECT_DIR/scripts/deploy.sh"

test -f "$PROJECT_DIR/deployment/index.html"

cmp "$PROJECT_DIR/app/index.html" \
    "$PROJECT_DIR/deployment/index.html"

echo "All deployment tests passed!"