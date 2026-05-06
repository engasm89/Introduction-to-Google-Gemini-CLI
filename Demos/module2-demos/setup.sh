#!/bin/bash

# Module 2 Demo Setup Script
# This script sets up the environment for Module 2 demo (debug-to-fix)

set -e  # Exit on error

echo "=========================================="
echo "Module 2 Demo Setup"
echo "=========================================="
echo ""

# Check for Node.js
echo "Checking for Node.js..."
if ! command -v node &> /dev/null; then
    echo "❌ Error: Node.js is not installed"
    echo "Please install Node.js from https://nodejs.org/"
    exit 1
fi
echo "✅ Node.js found: $(node --version)"

# Check for npm
echo "Checking for npm..."
if ! command -v npm &> /dev/null; then
    echo "❌ Error: npm is not installed"
    exit 1
fi
echo "✅ npm found: $(npm --version)"
echo ""

# Navigate to demo-repo directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEMO_REPO_DIR="$SCRIPT_DIR/demo-repo"

if [ ! -d "$DEMO_REPO_DIR" ]; then
    echo "❌ Error: demo-repo directory not found at $DEMO_REPO_DIR"
    exit 1
fi

cd "$DEMO_REPO_DIR"
echo "📁 Working directory: $(pwd)"
echo ""

# Install dependencies
echo "Installing dependencies..."
if [ ! -f "package.json" ]; then
    echo "❌ Error: package.json not found"
    exit 1
fi

npm install
echo "✅ Dependencies installed"
echo ""

# Verify server.js has the intentional bug
echo "Verifying demo state..."
if [ ! -f "server.js" ]; then
    echo "❌ Error: server.js not found"
    exit 1
fi

# Check if server.js has the division by zero bug (missing check)
if grep -q "case 'divide':" server.js && ! grep -q "b === 0\|b == 0" server.js; then
    echo "✅ Server.js has the intentional bug (division by zero not handled)"
else
    echo "⚠️  Warning: Server.js may have been fixed already"
    echo "For the demo to work, server.js should have division by zero bug"
fi
echo ""

# Check for Gemini CLI
echo "Checking for Gemini CLI..."
if ! command -v gemini &> /dev/null; then
    echo "⚠️  Warning: Gemini CLI not found"
    echo "Install it with: npm install -g @google/generative-ai-cli"
    echo ""
else
    echo "✅ Gemini CLI found: $(gemini --version 2>/dev/null || echo 'installed')"
    echo ""
fi

# Check for API key
echo "Checking for GEMINI_API_KEY..."
if [ -z "$GEMINI_API_KEY" ]; then
    echo "⚠️  Warning: GEMINI_API_KEY environment variable is not set"
    echo "Set it with: export GEMINI_API_KEY='your-api-key-here'"
    echo ""
else
    echo "✅ GEMINI_API_KEY is set"
    echo ""
fi

# Ensure port 3000 is free
echo "Checking port 3000..."
if lsof -Pi :3000 -sTCP:LISTEN -t >/dev/null 2>&1 ; then
    echo "⚠️  Warning: Port 3000 is in use"
    echo "Kill the process with: kill -9 \$(lsof -t -i:3000)"
    echo ""
else
    echo "✅ Port 3000 is available"
    echo ""
fi

echo "=========================================="
echo "✅ Setup complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Make sure GEMINI_API_KEY is set: export GEMINI_API_KEY='your-key'"
echo "2. Install Gemini CLI if needed: npm install -g @google/generative-ai-cli"
echo "3. Run the demo: npm start (in one terminal), npm test (in another)"
echo "4. Use commands from quick-commands.md to debug with agent"
echo ""
