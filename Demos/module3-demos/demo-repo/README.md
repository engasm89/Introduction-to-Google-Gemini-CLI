# Secure API Demo

A sample API demonstrating secure setup practices for use with Gemini CLI.

## Security Features Demonstrated

- Environment variables for secrets
- .gitignore to prevent committing sensitive files
- Example .env.example file (safe to commit)
- Proper secret handling practices

## Setup

1. Copy `.env.example` to `.env`:
   ```bash
   cp .env.example .env
   ```

2. Fill in your actual values in `.env` (never commit this file!)

3. Install dependencies:
   ```bash
   npm install
   ```

4. Run the server:
   ```bash
   npm start
   ```

## Security Notes

- ✅ `.env` is in `.gitignore` - safe from accidental commits
- ✅ `.env.example` shows structure without secrets
- ✅ API keys loaded from environment variables
- ✅ Never expose secrets in code or responses

## Using with Gemini CLI

When using Gemini CLI with this project:
- ✅ Safe: Show `.env.example` (no secrets)
- ❌ Never: Show `.env` contents (contains secrets)
- ✅ Safe: Show `.gitignore` (shows what's protected)
- ✅ Safe: Show code that uses `process.env` (no secrets exposed)

