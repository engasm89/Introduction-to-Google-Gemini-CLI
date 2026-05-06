# Module 1 Demo Scripts

## Clip 1: Introduction to Gemini CLI as an Agent
**Duration: ~4 minutes**

### Intro
"Welcome to Module 1. If you've ever found yourself copying code between your browser and editor, you know how frustrating that workflow can be. Today, we're going to explore Google Gemini CLI—a tool that transforms Gemini from a browser-based chat into a local AI agent that works directly in your terminal and development environment."

### Main Content

**What is Gemini CLI?**
"Gemini CLI is Google's command-line interface that turns Gemini into an autonomous agent. Unlike a simple chat interface, it can read files, write code, execute terminal commands, search the web, and make decisions about which tools to use—all without you leaving your terminal."

**The ReAct Loop**
"At its core, Gemini CLI uses a ReAct pattern—Reasoning and Acting. Here's how it works:
- **Prompt**: You give it a task like 'add error handling to this function'
- **Tool Selection**: The agent analyzes what tools it needs—maybe read a file, search documentation, or execute a test
- **Execution**: It runs those tools automatically
- **Result**: It gets feedback and decides if it needs more steps or if the task is complete

This loop continues until the task is done or the agent determines it can't proceed safely."

**Built-in Tools**
"Gemini CLI comes with several built-in tool categories:
- **File operations**: Read, write, and search files
- **Terminal execution**: Run commands safely
- **Code search**: Grep through your codebase
- **Web capabilities**: Fetch documentation or search for solutions

And here's where MCP—Model Context Protocol—comes in. MCP lets you extend the CLI with additional capabilities, either from local servers or remote services. This means you can add database access, API integrations, or custom tools that fit your specific workflow."

### Outro
"Now that we understand what Gemini CLI is and how it works, let's get it installed and running. In the next clip, we'll set up authentication and verify everything is working correctly."

---

## Clip 2: Installing and Authenticating the Gemini CLI
**Duration: ~4 minutes**

### Intro
"In this clip, we'll install the Gemini CLI, set up authentication, and verify that everything is configured correctly. By the end, you'll have a working Gemini CLI ready to use."

### Main Content - Step by Step

**Step 1: Installation**
"First, let's install the Gemini CLI. The installation method depends on your operating system."

*[Show terminal]*

**For macOS/Linux:**
```bash
# Using npm (recommended)
npm install -g @google/generative-ai-cli

# Or using Homebrew on macOS
brew install google-gemini-cli
```

**For Windows:**
```bash
npm install -g @google/generative-ai-cli
```

"Let me install it now using npm."

*[Execute installation command]*

```bash
npm install -g @google/generative-ai-cli
```

**Step 2: Authentication Setup**
"Now we need to authenticate. Gemini CLI uses Google Cloud authentication. You'll need a Google Cloud API key with Gemini API access enabled."

*[Show how to get API key]*

"First, get your API key from Google AI Studio or Google Cloud Console. Then set it as an environment variable:"

```bash
# macOS/Linux
export GEMINI_API_KEY="your-api-key-here"

# Windows (PowerShell)
$env:GEMINI_API_KEY="your-api-key-here"

# Windows (CMD)
set GEMINI_API_KEY=your-api-key-here
```

"For persistent setup, add this to your shell profile (.bashrc, .zshrc, etc.):"

```bash
echo 'export GEMINI_API_KEY="your-api-key-here"' >> ~/.zshrc
source ~/.zshrc
```

**Step 3: Verify Installation**
"Let's verify the installation and check the active model:"

```bash
# Check CLI version
gemini --version

# Verify authentication and active model
gemini config show
```

*[Execute commands and show output]*

**Step 4: Simple Request Test**
"Now let's run a simple request to confirm everything is wired correctly:"

```bash
gemini "What is 2+2? Respond in one sentence."
```

*[Execute and show response]*

**Step 5: Sanity Checks**
"Let's perform quick sanity checks to confirm tooling is available:"

```bash
# Check available tools
gemini /tools

# Check agent stats
gemini /stats
```

*[Execute commands and explain output]*

"Great! The CLI is installed, authenticated, and ready. The `/tools` command shows us what capabilities are available, and `/stats` gives us performance information."

### Outro
"Perfect! We have Gemini CLI installed and authenticated. In the next clip, we'll put it to work on a real development task. We'll see how the agent inspects a repository, makes changes, and verifies the results—all from the terminal."

---

## Clip 3: Demo - First Agent-Assisted Workflow
**Duration: ~4 minutes**

### Intro
"Now for the exciting part—watching Gemini CLI work as an agent on a real development task. We have a simple Todo API project, and we're going to ask the agent to add a feature. Watch how it inspects the codebase, chooses the right tools, and makes the changes safely."

### Main Content - Step by Step

**Step 1: Inspect the Repository**
"First, let's see what we're working with. We have a simple Node.js Express API for managing todos."

*[Show directory structure]*

```bash
cd demo-repo
ls -la
cat package.json
cat server.js
```

*[Execute and show files]*

"This is a basic REST API with GET and POST endpoints. Now let's start the Gemini CLI and ask it to inspect the repository:"

```bash
gemini
```

*[Start interactive session]*

"Now I'll ask the agent to examine the codebase:"

```
Examine this repository and tell me what it does. List the main files and their purpose.
```

*[Show agent response - it should read files and summarize]*

**Step 2: Request a Change**
"Good! The agent understands the codebase. Now let's request a small but meaningful change. We'll ask it to add a PUT endpoint to update todos:"

```
Add a PUT endpoint to update an existing todo. The endpoint should be /api/todos/:id and accept a JSON body with optional 'task' and 'completed' fields. Update only the fields provided.
```

*[Show agent thinking process - it will:*
- *Read server.js*
- *Understand the existing structure*
- *Add the PUT endpoint*
- *Show the changes]*

**Step 3: Verify the Changes**
"Great! The agent has made the changes. Let's verify them:"

*[Exit gemini CLI, show the updated file]*

```bash
cat server.js
```

*[Highlight the new PUT endpoint]*

"Now let's test it. First, start the server:"

```bash
npm start
```

*[Start server in background or new terminal]*

"Now let's test the new endpoint:"

```bash
# Test updating a todo
curl -X PUT http://localhost:3000/api/todos/1 \
  -H "Content-Type: application/json" \
  -d '{"task": "Updated task", "completed": true}'

# Verify the update
curl http://localhost:3000/api/todos/1
```

*[Execute and show successful response]*

**Step 4: Safety Boundaries Discussion**
"Before we finish, let's talk about safety. Notice what the agent did and didn't do:

**What it did safely:**
- Read files in the current directory
- Modified only the file we asked about
- Used standard Express patterns
- Made logical, testable changes

**What you should NOT expose:**
- API keys or secrets (use environment variables)
- Production credentials
- Sensitive user data
- Private keys or certificates

Always review the agent's changes before committing, especially in production codebases. The agent is powerful but not infallible."

### Outro
"Excellent! We've completed our first agent-assisted workflow. The Gemini CLI inspected our repository, understood the code structure, added a new endpoint, and we verified it works. This is just the beginning—in Module 2, we'll explore more advanced commands and tackle debugging scenarios. See you there!"

---

## Quick Reference: Commands Used

### Installation
```bash
npm install -g @google/generative-ai-cli
export GEMINI_API_KEY="your-key"
```

### Verification
```bash
gemini --version
gemini config show
gemini /tools
gemini /stats
```

### Basic Usage
```bash
gemini "your question here"
gemini  # Starts interactive session
```

### Demo Repository Commands
```bash
cd demo-repo
npm install
npm start  # Terminal 1
npm test   # Terminal 2
```

