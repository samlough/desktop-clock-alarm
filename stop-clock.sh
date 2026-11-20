#!/bin/bash

# Desktop Clock & Alarm Stop Script
# This script stops the Rails server

echo "🛑 Stopping Desktop Clock & Alarm..."

# Get the directory where this script is located
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$DIR"

# Check if PID file exists
if [ -f tmp/server.pid ]; then
    SERVER_PID=$(cat tmp/server.pid)

    # Check if process is running
    if ps -p $SERVER_PID > /dev/null 2>&1; then
        echo "Stopping server (PID: $SERVER_PID)..."
        kill $SERVER_PID
        rm tmp/server.pid
        echo "✅ Server stopped!"
    else
        echo "⚠️  Server not running (PID file exists but process is dead)"
        rm tmp/server.pid
    fi
else
    # Try to find any Rails server on port 3000
    PID=$(lsof -ti:3000)
    if [ -n "$PID" ]; then
        echo "Found server on port 3000 (PID: $PID)"
        echo "Stopping server..."
        kill $PID
        echo "✅ Server stopped!"
    else
        echo "⚠️  No server running on port 3000"
    fi
fi
