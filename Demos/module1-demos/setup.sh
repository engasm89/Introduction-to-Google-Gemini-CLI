#!/bin/bash

# Module 1 Demo Setup Script
# This script sets up the environment for Module 1 demo

set -e  # Exit on error

echo "=========================================="
echo "Module 1 Demo Setup"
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

# Test server can start (briefly)
echo "Testing server startup..."
timeout 3 npm start 2>/dev/null || true
echo "✅ Server test completed"
echo ""

echo "=========================================="
echo "✅ Setup complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Make sure GEMINI_API_KEY is set: export GEMINI_API_KEY='your-key'"
echo "2. Install Gemini CLI if needed: npm install -g @google/generative-ai-cli"
echo "3. Run the demo commands from quick-commands.md"
echo "4. Or start the server: cd demo-repo && npm start"
echo ""
