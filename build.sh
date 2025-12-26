#!/bin/bash

# Exit on error
set -e

echo "🏗️  Building UrbanNest Web Client..."

if [ -d "urbannest-web" ]; then
    cd urbannest-web
    npm run build
    cd ..
    echo "✅ Build complete! Artifacts are in urbannest-web/dist"
else
    echo "❌ Error: urbannest-web directory not found!"
    exit 1
fi
