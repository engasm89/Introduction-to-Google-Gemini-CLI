# Module 1 - Step-by-Step Instructions

## Quick Reference: What's Fixed and What's Not

### ✅ Fixed/Ready
- Demo repository structure
- Sample Todo API code
- Installation commands
- Authentication setup
- Basic verification commands

### ⚠️ Needs Your Input
- Your actual API key (replace placeholder)
- Your preferred terminal setup
- Your recording software preferences

---

## Pre-Demo Setup (Do This First)

### 1. Prepare Demo Repository

```bash
# Navigate to the demo repo directory
cd module1-demos/demo-repo

# Install dependencies
npm install

# Test that it works
npm start
# (In another terminal)
npm test
# Stop the server (Ctrl+C)
```

**Expected Result**: Server starts, tests pass, API responds correctly.

### 2. Set Up API Key

```bash
# Get your API key from https://ai.google.dev or Google Cloud Console
# Then set it (choose your shell):

# macOS/Linux (bash/zsh)
export GEMINI_API_KEY="your-actual-api-key-here"

# Windows PowerShell
$env:GEMINI_API_KEY="your-actual-api-key-here"

# Windows CMD
set GEMINI_API_KEY=your-actual-api-key-here

# Verify it's set
echo $GEMINI_API_KEY  # macOS/Linux
echo $env:GEMINI_API_KEY  # Windows PowerShell
```

### 3. Install Gemini CLI

```bash
# Install globally
npm install -g @google/generative-ai-cli

# Verify installation
gemini --version
```

**Expected Result**: Version number displayed.

### 4. Verify Authentication

```bash
# Check config
gemini config show

# Test with simple query
gemini "Say hello in one sentence"
```

**Expected Result**: Config shows your API key (masked), query returns response.

---

## Clip 1: Introduction (No Code Needed)

### What to Do
1. **Open presentation slides** (if using) or prepare talking points
2. **Record screen** with slides/diagrams
3. **Follow script** from `module1-demo-scripts.md`
4. **Use speaker notes** from `module1-speaker-notes.md`

### Key Visuals Needed
- Comparison: Browser Chat vs CLI Agent
- ReAct Loop diagram
- Tool categories list
- MCP architecture (optional)

### Timing
- Total: 4 minutes
- Intro: 30 seconds
- Main content: 3 minutes
- Outro: 30 seconds

---

## Clip 2: Installation and Authentication

### Step-by-Step Recording Steps

#### Step 1: Show Current State
```bash
# Show terminal is clean
clear

# Check if CLI is installed (should show "command not found" initially)
gemini --version
```

**What to Say**: "Let's start fresh and install Gemini CLI from scratch."

#### Step 2: Installation
```bash
# Show the installation command
npm install -g @google/generative-ai-cli

# Wait for installation (this may take 30-60 seconds)
# While waiting, explain: "This installs the CLI globally so we can use it from anywhere"
```

**What to Say**: "We're installing the CLI globally using npm. This gives us the `gemini` command system-wide."

#### Step 3: Verify Installation
```bash
# Check version
gemini --version

# Should show version number
```

**What to Say**: "Good, the installation worked. Now let's set up authentication."

#### Step 4: Authentication Setup
```bash
# Show where to get API key (open browser or explain)
# Then set the key
export GEMINI_API_KEY="your-actual-key-here"

# Verify it's set
echo $GEMINI_API_KEY
# (Should show your key - be careful in recording!)
```

**What to Say**: "I've set my API key as an environment variable. Notice I'm not hardcoding it in any files—this is a security best practice."

#### Step 5: Verify Authentication
```bash
# Check config
gemini config show

# Test with simple query
gemini "What is 2+2? Respond in one sentence."
```

**What to Say**: "The config command shows our authentication is working. Let's test it with a simple query."

#### Step 6: Sanity Checks
```bash
# Check available tools
gemini /tools

# Check stats
gemini /stats
```

**What to Say**: "These commands show us what the agent can do. We'll explore these more in Module 2."

### Recording Checklist
- [ ] Show installation command
- [ ] Show successful installation
- [ ] Show API key setup (masked)
- [ ] Show config verification
- [ ] Show simple query test
- [ ] Show /tools output
- [ ] Show /stats output

---

## Clip 3: First Agent-Assisted Workflow

### Step-by-Step Recording Steps

#### Step 1: Show Repository Structure
```bash
# Navigate to demo repo
cd module1-demos/demo-repo

# Show structure
ls -la

# Show key files
cat package.json
cat server.js
```

**What to Say**: "Here's our demo project—a simple Todo API. Let's see what the agent can do with it."

#### Step 2: Start Interactive Session
```bash
# Start Gemini CLI
gemini
```

**What to Say**: "I'm starting an interactive session. Now I can have a conversation with the agent."

#### Step 3: Agent Inspects Repository
```
# In Gemini CLI, type:
Examine this repository and tell me what it does. List the main files and their purpose.
```

**What to Say**: "Watch how the agent reads the files and understands the structure."

**Expected**: Agent reads files, summarizes the API structure.

#### Step 4: Request a Change
```
# In Gemini CLI, type:
Add a PUT endpoint to update an existing todo. The endpoint should be /api/todos/:id and accept a JSON body with optional 'task' and 'completed' fields. Update only the fields provided.
```

**What to Say**: "Now I'm asking for a specific feature. Watch how the agent chooses which tools to use."

**Expected**: Agent reads server.js, adds PUT endpoint, shows changes.

#### Step 5: Exit and Review Changes
```bash
# Exit Gemini CLI (type 'exit' or Ctrl+D)
exit

# Show the updated file
cat server.js
```

**What to Say**: "Let's see what the agent changed. Notice it added the PUT endpoint following the same pattern as the existing code."

**Expected**: server.js now has PUT endpoint around line 35-50.

#### Step 6: Test the Changes
```bash
# Start the server (Terminal 1)
npm start

# In another terminal (Terminal 2), test the endpoint
curl -X PUT http://localhost:3000/api/todos/1 \
  -H "Content-Type: application/json" \
  -d '{"task": "Updated task", "completed": true}'

# Verify the update
curl http://localhost:3000/api/todos/1
```

**What to Say**: "Perfect! The endpoint works. The agent successfully added the feature and it's functioning correctly."

#### Step 7: Safety Discussion
**What to Say**: "Before we finish, let's talk about safety. The agent only modified files in this directory. It didn't access system files, environment variables, or anything outside this project. Always review changes before committing, especially in production."

### Recording Checklist
- [ ] Show repo structure
- [ ] Start Gemini CLI session
- [ ] Agent inspects repo (show output)
- [ ] Request PUT endpoint (show agent thinking)
- [ ] Show updated server.js
- [ ] Start server
- [ ] Test PUT endpoint
- [ ] Show successful response
- [ ] Discuss safety boundaries

---

## Troubleshooting Guide

### Installation Issues

**Problem**: `gemini: command not found`
**Solution**: 
```bash
# Check if npm global bin is in PATH
npm config get prefix
# Add to PATH if needed (add to ~/.zshrc or ~/.bashrc)
export PATH="$PATH:$(npm config get prefix)/bin"
```

**Problem**: Installation fails with permission error
**Solution**:
```bash
# Use sudo (macOS/Linux)
sudo npm install -g @google/generative-ai-cli

# Or fix npm permissions
mkdir ~/.npm-global
npm config set prefix '~/.npm-global'
export PATH=~/.npm-global/bin:$PATH
```

### Authentication Issues

**Problem**: `Authentication failed` or `Invalid API key`
**Solution**:
- Verify API key is correct (no extra spaces)
- Check API key is enabled for Gemini API
- Try regenerating the key
- Verify environment variable is set: `echo $GEMINI_API_KEY`

**Problem**: API key not persisting
**Solution**:
```bash
# Add to shell profile
echo 'export GEMINI_API_KEY="your-key"' >> ~/.zshrc  # or ~/.bashrc
source ~/.zshrc
```

### Demo Repository Issues

**Problem**: `npm install` fails
**Solution**:
```bash
# Clear cache and retry
npm cache clean --force
rm -rf node_modules package-lock.json
npm install
```

**Problem**: Server won't start
**Solution**:
- Check Node.js version: `node --version` (need v14+)
- Check port 3000 is available: `lsof -i :3000`
- Try different port in server.js

**Problem**: Tests fail
**Solution**:
- Make sure server is running first
- Check server.js has all endpoints
- Verify curl is installed: `which curl`

### Agent Issues

**Problem**: Agent doesn't read files
**Solution**:
- Make sure you're in the demo-repo directory
- Check file permissions
- Try explicit path: "Read the file server.js"

**Problem**: Agent makes wrong changes
**Solution**:
- Be more specific in your request
- Review changes before accepting
- Use version control (git) to revert if needed

---

## Post-Recording Checklist

### For Each Clip
- [ ] Audio is clear
- [ ] Screen is readable
- [ ] Commands executed successfully
- [ ] Timing matches target duration
- [ ] Intro and outro included

### For Module 1 Overall
- [ ] All 3 clips recorded
- [ ] Smooth transitions between clips
- [ ] All objectives covered
- [ ] Safety discussion included
- [ ] Working code demonstrated

---

## Additional Resources

### Documentation Links (Mention in Course)
- Gemini CLI: https://github.com/google/generative-ai-cli
- Google AI Studio: https://ai.google.dev
- MCP Protocol: https://modelcontextprotocol.io

### Sample Repository Structure
```
module1-demos/
├── demo-repo/
│   ├── package.json
│   ├── server.js
│   ├── test.js
│   ├── README.md
│   └── .gitignore
├── module1-demo-scripts.md
├── module1-speaker-notes.md
└── module1-step-by-step-instructions.md (this file)
```

