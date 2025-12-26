#!/bin/bash

# Exit on error
set -e

echo "🚀 Setting up UrbanNest Environment..."

# Setup API
echo "📦 Installing API dependencies..."
if [ -d "urbannest-api" ]; then
    cd urbannest-api
    npm install
    # Create .env if it doesn't exist
    if [ ! -f ".env" ]; then
        echo "⚠️  Creating default .env for API..."
        echo "PORT=5000" > .env
        echo "MONGO_URI=mongodb://localhost:27017/urbannest" >> .env
        echo "JWT_SECRET=urbannest_secret_key_change_me" >> .env
    fi
    cd ..
else
    echo "❌ Error: urbannest-api directory not found!"
    exit 1
fi

# Setup Web
echo "📦 Installing Web dependencies..."
if [ -d "urbannest-web" ]; then
    cd urbannest-web
    npm install
    cd ..
else
    echo "❌ Error: urbannest-web directory not found!"
    exit 1
fi

echo "✅ Setup complete! You can now run './start-application.sh' to start the project."
