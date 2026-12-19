#!/bin/bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE="$PROJECT_DIR/app/index.html"
DESTINATION="$PROJECT_DIR/deployment"

echo "Starting Linux DevOps deployment..."

if [ ! -f "$SOURCE" ]; then
    echo "ERROR: Application file not found."
    exit 1
fi

mkdir -p "$DESTINATION"

cp "$SOURCE" "$DESTINATION/index.html"

echo "Deployment completed successfully!"
echo "Output: $DESTINATION/index.html"