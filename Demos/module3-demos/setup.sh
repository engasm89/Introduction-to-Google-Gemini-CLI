#!/bin/bash

# Module 3 Demo Setup Script
# This script sets up the environment for Module 3 demo (security & guardrails)

set -e  # Exit on error

echo "=========================================="
echo "Module 3 Demo Setup"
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

# Check/create .env.example
echo "Checking .env.example..."
if [ ! -f ".env.example" ]; then
    echo "Creating .env.example file..."
    cat > .env.example << 'EOF'
# Environment Variables Example
# Copy this file to .env and fill in your actual values
# NEVER commit .env to version control!

# API Configuration
API_KEY=your-api-key-here
DATABASE_URL=postgresql://user:password@localhost:5432/mydb

# Service Configuration
PORT=3000
NODE_ENV=development

# External Service Keys (examples - use your actual services)
STRIPE_SECRET_KEY=sk_test_your_stripe_key
AWS_ACCESS_KEY_ID=your_aws_access_key
AWS_SECRET_ACCESS_KEY=your_aws_secret_key

# Gemini API Key (for Gemini CLI usage)
GEMINI_API_KEY=your-gemini-api-key-here
EOF
    echo "✅ .env.example created"
else
    echo "✅ .env.example exists"
fi
echo ""

# Check/create .env (with demo values)
echo "Checking .env file..."
if [ ! -f ".env" ]; then
    echo "Creating .env file with demo values..."
    cat > .env << 'EOF'
# DO NOT COMMIT THIS FILE!
# This file contains sensitive information (demo values only)

API_KEY=demo-api-key-12345-secret
DATABASE_URL=postgresql://demo:demo123@localhost:5432/demodb
PORT=3000
NODE_ENV=development
GEMINI_API_KEY=demo-gemini-key-placeholder
EOF
    echo "✅ .env created with demo values"
    echo "⚠️  Remember: These are demo values only - not real secrets!"
else
    echo "✅ .env exists (preserving existing file)"
fi
echo ""

# Verify .gitignore includes .env
echo "Verifying .gitignore..."
if [ ! -f ".gitignore" ]; then
    echo "⚠️  Warning: .gitignore not found - creating one..."
    echo ".env" > .gitignore
    echo ".env.local" >> .gitignore
    echo ".env.*.local" >> .gitignore
    echo "node_modules/" >> .gitignore
    echo "✅ .gitignore created with .env entries"
elif grep -q "^\.env$" .gitignore || grep -q "\.env" .gitignore; then
    echo "✅ .env is in .gitignore"
else
    echo "⚠️  Warning: .env might not be in .gitignore"
    echo "Adding .env to .gitignore..."
    echo ".env" >> .gitignore
    echo "✅ Added .env to .gitignore"
fi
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

# Verify dotenv is in dependencies
echo "Verifying dotenv package..."
if npm list dotenv >/dev/null 2>&1; then
    echo "✅ dotenv package installed"
else
    echo "⚠️  Warning: dotenv package not found"
    echo "Installing dotenv..."
    npm install dotenv
    echo "✅ dotenv installed"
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

# Verify security setup
echo "Verifying security setup..."
SECURITY_OK=true

if [ ! -f ".env" ]; then
    echo "⚠️  .env file not found"
    SECURITY_OK=false
fi

if [ ! -f ".env.example" ]; then
    echo "⚠️  .env.example file not found"
    SECURITY_OK=false
fi

if ! grep -q "\.env" .gitignore 2>/dev/null; then
    echo "⚠️  .env might not be in .gitignore"
    SECURITY_OK=false
fi

if [ "$SECURITY_OK" = true ]; then
    echo "✅ Security setup verified"
else
    echo "⚠️  Some security checks failed - please review"
fi
echo ""

# Check if team-guardrails.md exists
if [ -f "team-guardrails.md" ]; then
    echo "✅ team-guardrails.md exists"
else
    echo "⚠️  Warning: team-guardrails.md not found"
fi
echo ""

echo "=========================================="
echo "✅ Setup complete!"
echo "=========================================="
echo ""
echo "Security Status:"
echo "  • .env file: $([ -f .env ] && echo '✅ Created' || echo '❌ Missing')"
echo "  • .env.example: $([ -f .env.example ] && echo '✅ Created' || echo '❌ Missing')"
echo "  • .env in .gitignore: $(grep -q '\.env' .gitignore 2>/dev/null && echo '✅ Yes' || echo '❌ No')"
echo ""
echo "Next steps:"
echo "1. Review .env file (contains demo values only)"
echo "2. Review .env.example file (safe to commit)"
echo "3. Verify .gitignore includes .env"
echo "4. Set real GEMINI_API_KEY: export GEMINI_API_KEY='your-key'"
echo "5. Run commands from quick-commands.md"
echo ""
