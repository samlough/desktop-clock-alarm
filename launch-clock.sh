#!/bin/bash

# Desktop Clock & Alarm Launcher
# This script starts the Rails server and opens the app

echo "🕐 Starting Desktop Clock & Alarm..."

# Get the directory where this script is located
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$DIR"

# Check if server is already running
if lsof -Pi :3000 -sTCP:LISTEN -t >/dev/null ; then
    echo "⚠️  Server already running on port 3000"
    echo "Opening app..."
    open "http://localhost:3000"
    exit 0
fi

# Start Rails server in the background
echo "Starting server..."
rails server > /dev/null 2>&1 &
SERVER_PID=$!

# Save PID to file so we can stop it later
echo $SERVER_PID > tmp/server.pid

# Wait for server to be ready
echo "Waiting for server to start..."
for i in {1..30}; do
    if curl -s http://localhost:3000 > /dev/null 2>&1; then
        echo "✅ Server ready!"
        break
    fi
    sleep 0.5
done

# Open in browser
echo "Opening Desktop Clock & Alarm..."
open "http://localhost:3000"

echo ""
echo "✨ App is running!"
echo "To stop the server, run: ./stop-clock.sh"
echo "Or press Ctrl+C in this window and run: kill $SERVER_PID"
echo ""

# Keep script running
wait $SERVER_PID
