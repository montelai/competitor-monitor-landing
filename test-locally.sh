#!/bin/bash
# Test Competitor Monitor Landing Locally
# Usage: ./test-locally.sh [port]

PORT=${1:-9999}

echo "🖥️  Starting local server on http://localhost:$PORT"
echo "   Press Ctrl+C to stop"
echo ""

# Option 1: Python (most systems have it)
if command -v python3 &> /dev/null; then
    echo "Using Python HTTP server..."
    python3 -m http.server $PORT
    exit 0
fi

# Option 2: Node.js
if command -v npx &> /dev/null; then
    echo "Using Node.js serve..."
    npx serve -p $PORT
    exit 0
fi

# Option 3: Docker
if command -v docker &> /dev/null; then
    echo "Using Docker..."
    docker run -d -p $PORT:80 -v $(pwd):/usr/share/nginx/html nginx:alpine
    echo "Server running in Docker. Stop with: docker stop \$(docker ps -q --filter ancestor=nginx:alpine)"
    exit 0
fi

echo "❌ No suitable server found. Install Python, Node.js, or Docker."
exit 1
