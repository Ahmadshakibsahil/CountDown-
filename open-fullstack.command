#!/bin/bash
cd "$(dirname "$0")/fullstack-version"

echo "🚀 Starting Countdown Timer Fullstack Version"
echo "=============================================="

# Check if PostgreSQL is running
echo "📊 Checking PostgreSQL..."
if ! pg_isready -q; then
    echo "❌ PostgreSQL is not running. Please start PostgreSQL first."
    echo "   On macOS with Homebrew: brew services start postgresql"
    echo "   Or install PostgreSQL and start the service."
    exit 1
fi

echo "✅ PostgreSQL is running"

# Check if .env file exists
if [ ! -f "backend/.env" ]; then
    echo "📝 Creating .env file..."
    cp backend/env.example backend/.env
    echo "⚠️  Please edit backend/.env with your database credentials"
fi

# Install backend dependencies
echo "📦 Installing backend dependencies..."
cd backend
if [ ! -d "node_modules" ]; then
    npm install
fi

# Initialize database
echo "🗄️  Initializing database..."
npm run init-db

# Start backend server
echo "🔧 Starting backend server..."
npm run dev &
BACKEND_PID=$!

# Wait for backend to start
sleep 3

# Open frontend in Chrome
echo "🌐 Opening frontend in Chrome..."
cd ../frontend
open -a "Google Chrome" "$(pwd)/index.html"

echo "✅ Fullstack version is running!"
echo "   Backend: http://localhost:5000"
echo "   Frontend: $(pwd)/index.html"
echo ""
echo "Press Ctrl+C to stop the backend server"

# Wait for user to stop
wait $BACKEND_PID 