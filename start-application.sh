#!/bin/bash

echo "🚀 Starting UrbanNest..."

# Function to kill processes on exit
cleanup() {
    echo ""
    echo "🛑 Shutting down services..."
    kill $API_PID $WEB_PID 2>/dev/null
    exit
}

# Trap SIGINT (Ctrl+C) and call cleanup
trap cleanup SIGINT SIGTERM

# Start API
echo "🔌 Starting API Server..."
cd urbannest-api
npm run dev &
API_PID=$!
cd ..

# Wait a moment for API to initialize
sleep 2

# Start Web
echo "💻 Starting Web Client..."
cd urbannest-web
npm run dev &
WEB_PID=$!
cd ..

echo "✅ Both services are running."
echo "   - API: http://localhost:5000"
echo "   - Web: http://localhost:5173"
echo "Press Ctrl+C to stop."

# Wait for both processes
wait $API_PID $WEB_PID
