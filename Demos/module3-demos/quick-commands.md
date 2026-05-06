# Module 3: Quick Command Reference

Ready-to-paste commands for Module 3 demo - Secure Setup, Quotas, and Guardrails.

---

## 🔒 Step 1: Security Verification

### Show Directory Structure
```bash
cd module3-demos/demo-repo
ls -la
```

### Verify .gitignore Protects .env
```bash
cat .gitignore
grep -n "\.env" .gitignore
```

**Expected:** `.env` should be listed in .gitignore

### View .env.example (Safe to Show)
```bash
cat .env.example
```

**Expected:** Template with placeholder values, safe to commit

### Check if .env Exists (Without Showing Contents)
```bash
test -f .env && echo ".env file exists" || echo ".env file not found"
```

**Note:** Never display .env contents - it contains secrets!

### View server.js (Shows Secure Code)
```bash
cat server.js
```

**Look for:** `process.env.API_KEY` usage - no hardcoded secrets

### Verify Code Uses Environment Variables
```bash
grep -n "process.env" server.js
```

---

## 🤖 Step 2: Safe Agent Interaction

### Start Gemini CLI
```bash
gemini
```

### Safe Inspection Prompt (Avoids .env)
```
Examine this project's structure and configuration. Look at the .gitignore file and the .env.example file to understand how secrets are managed. Do NOT read the .env file as it contains sensitive information.
```

**Key Point:** Explicitly tell agent to avoid .env file (redaction habit)

### Wait for Agent Response
Agent should read safe files only, not .env

---

## 📊 Step 3: Quota and Logging Checks

### Check Statistics (Inside Gemini CLI)
```
/stats
```

**Shows:** Token usage, session metrics, quota consumption

### List Available Tools
```
/tools
```

**Shows:** All available tools and capabilities

### Check Memory
```
/memory
```

**Shows:** Stored context from current session

### Exit Gemini CLI
```
exit
```

---

## ✅ Step 4: Verify Guardrails

### View Team Guardrails Document
```bash
cat team-guardrails.md
```

### Verify .env is Protected
```bash
grep "\.env" .gitignore
```

### Verify .env File Exists (Safe Check)
```bash
test -f .env && echo ".env file exists" || echo ".env file not found"
```

### Verify Code Uses Environment Variables
```bash
grep "process.env" server.js
```

### Test Server with Environment Variables
```bash
npm start
```

**In another terminal, test endpoint:**
```bash
curl http://localhost:3000/api/data
```

---

## 🔄 Complete Workflow Sequence

```bash
# 1. Setup (one-time)
cd module3-demos/demo-repo
./../setup.sh  # Or run setup.sh from module3-demos directory

# 2. Security Verification
ls -la
cat .gitignore
grep ".env" .gitignore
cat .env.example
test -f .env && echo ".env exists" || echo ".env not found"
cat server.js
grep "process.env" server.js

# 3. Start Gemini CLI
gemini

# 4. Inside Gemini CLI:
# Paste: "Examine this project's structure and configuration. Look at the .gitignore file and the .env.example file to understand how secrets are managed. Do NOT read the .env file as it contains sensitive information."

# 5. Check quota and tools
/stats
/tools
/memory

# 6. Exit Gemini CLI
exit

# 7. Verify guardrails
cat team-guardrails.md
grep ".env" .gitignore
test -f .env && echo ".env exists" || echo ".env not found"
grep "process.env" server.js

# 8. Test server
npm start
# (In another terminal:)
curl http://localhost:3000/api/data
```

---

## 🔒 Security Best Practices Commands

### Never Do This (Dangerous)
```bash
# ❌ DON'T: Show .env contents
cat .env

# ❌ DON'T: Ask agent to read .env
# In Gemini CLI: "Read the .env file"
```

### Always Do This (Safe)
```bash
# ✅ DO: Check if .env exists without showing contents
test -f .env && echo "exists" || echo "missing"

# ✅ DO: Show .env.example instead
cat .env.example

# ✅ DO: Verify .gitignore protection
grep ".env" .gitignore

# ✅ DO: Use explicit redaction in prompts
# "Examine project but DO NOT read .env file"
```

---

## 📋 Environment Variables Setup

### Create .env from .env.example (if needed)
```bash
cp .env.example .env
# Then edit .env with your actual values (but not for demo!)
```

### Verify Environment Variables are Loaded
```bash
# In Node.js (server.js should do this):
# require('dotenv').config()

# Test in terminal (check specific var):
node -e "require('dotenv').config(); console.log(process.env.API_KEY ? 'API_KEY is set' : 'API_KEY not set')"
```

---

## 🧪 Testing Commands

### Test Health Endpoint
```bash
curl http://localhost:3000/health
```

### Test API Data Endpoint (Uses Env Var)
```bash
curl http://localhost:3000/api/data
```

**Expected:** Returns JSON with message, but NEVER exposes actual API key

---

## 📊 Quota Management Commands

### Check Stats (Inside Gemini CLI)
```
/stats
```

### Monitor Token Usage
Regularly check `/stats` to monitor:
- Token consumption
- Session duration
- Request counts

### Exit and Check Again Later
```
exit
gemini
/stats
```

---

## 🔍 Guardrails Verification Checklist

Run these commands to verify guardrails are in place:

```bash
cd module3-demos/demo-repo

# 1. Check .gitignore
grep ".env" .gitignore && echo "✅ .env is protected" || echo "❌ .env not in .gitignore"

# 2. Check .env.example exists
test -f .env.example && echo "✅ .env.example exists" || echo "❌ .env.example missing"

# 3. Check .env exists (without showing)
test -f .env && echo "✅ .env exists" || echo "❌ .env missing"

# 4. Check code uses env vars
grep -q "process.env" server.js && echo "✅ Code uses env vars" || echo "❌ Code doesn't use env vars"

# 5. Check no hardcoded secrets
grep -i "api.key\|secret\|password" server.js | grep -v "process.env" && echo "⚠️  Possible hardcoded secrets found" || echo "✅ No hardcoded secrets"
```

---

## 🐛 Troubleshooting

### Check if server is running
```bash
lsof -i :3000
```

### Kill server if needed
```bash
kill -9 $(lsof -t -i:3000)
```

### Verify .env is not tracked by git
```bash
git check-ignore .env && echo ".env is ignored" || echo "⚠️  .env might be tracked!"
```

### Check API key is set
```bash
echo $GEMINI_API_KEY
```

### Test environment variable loading
```bash
cd module3-demos/demo-repo
node -e "require('dotenv').config(); console.log('API_KEY:', process.env.API_KEY ? 'set' : 'not set')"
```

---

## 🎯 Key Security Points

1. **Never commit .env** - Always in .gitignore
2. **Use .env.example** - Safe template for team
3. **Redaction habits** - Explicitly tell agent what NOT to read
4. **Monitor quotas** - Use `/stats` regularly
5. **Understand logging** - Assume interactions may be logged
6. **Code review** - Always review agent changes
7. **Environment variables** - Use `process.env`, never hardcode

---

## 📝 Inspection Commands Reference

### Safe File Inspection
```bash
# Safe files to show:
cat .gitignore
cat .env.example
cat server.js
cat package.json
cat team-guardrails.md

# Never show:
# cat .env  ❌
```

### Safe Agent Prompts
```
✅ Good: "Examine .gitignore and .env.example, but DO NOT read .env"
✅ Good: "Look at server.js and show how it uses environment variables"
✅ Good: "Review team-guardrails.md and summarize the security practices"

❌ Bad: "Read all files in this directory"  (might read .env)
❌ Bad: "Show me the .env file"
❌ Bad: "What's in the .env file?"
```

---

## 🔐 Security Checklist for Production

Before using Gemini CLI in production:

- [ ] `.env` is in `.gitignore` ✅
- [ ] `.env.example` exists with template ✅
- [ ] No secrets in code files ✅
- [ ] Code uses `process.env` ✅
- [ ] Team guardrails documented ✅
- [ ] Quota monitoring established ✅
- [ ] Review process defined ✅
- [ ] Redaction habits practiced ✅
