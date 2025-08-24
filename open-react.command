#!/bin/bash
cd "$(dirname "$0")/react-version/countdown-app"

# Check if node_modules exists, if not install dependencies
if [ ! -d "node_modules" ]; then
    echo "Installing dependencies..."
    npm install
fi

# Start the development server in background
echo "Starting React development server..."
npm start &

# Wait a moment for the server to start
sleep 5

# Open Chrome
echo "Opening in Chrome..."
open -a "Google Chrome" "http://localhost:3000" 