# Setup Instructions for Module 3 Clip 3 Demo

## Create .env.example file

Create a file named `.env.example` with this content:

```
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
```

## Create .env file

Create a file named `.env` with demo values (NOT real secrets):

```
# DO NOT COMMIT THIS FILE!
# This file contains sensitive information

API_KEY=demo-api-key-12345-secret
DATABASE_URL=postgresql://demo:demo123@localhost:5432/demodb
PORT=3000
NODE_ENV=development
GEMINI_API_KEY=demo-gemini-key-placeholder
```

**Important:** 
- Use demo/placeholder values only for recording
- Never use real secrets in demo files
- The .env file is already in .gitignore (safe)

## Verify Setup

After creating both files:

```bash
# Verify .env.example exists and is safe
cat .env.example

# Verify .env exists (but don't show contents)
test -f .env && echo ".env file exists" || echo ".env file not found"

# Verify .env is in .gitignore
grep ".env" .gitignore
```

## Install Dependencies

```bash
npm install
```

Now you're ready to record!

