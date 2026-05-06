# Module 1: Quick Command Reference

Ready-to-paste commands for Module 1 demo - Getting Started with Gemini CLI.

---

## 🔧 Setup Commands

### Install Gemini CLI
```bash
npm install -g @google/generative-ai-cli
```

### Set API Key (macOS/Linux)
```bash
export GEMINI_API_KEY="your-api-key-here"
```

### Set API Key (Windows PowerShell)
```powershell
$env:GEMINI_API_KEY="your-api-key-here"
```

### Verify Installation
```bash
gemini --version
gemini config show
```

---

## 📁 Repository Inspection

### Navigate to Demo Repo
```bash
cd module1-demos/demo-repo
```

### Show Directory Structure
```bash
ls -la
```

### View Project Files
```bash
cat package.json
cat server.js
cat README.md
```

---

## 🤖 Agent Interaction Commands

### Start Gemini CLI
```bash
gemini
```

### Prompt 1: Inspect Repository
```
Examine this repository and tell me what it does. List the main files and their purpose.
```

### Prompt 2: Request PUT Endpoint
```
Add a PUT endpoint to update an existing todo. The endpoint should be /api/todos/:id and accept a JSON body with optional 'task' and 'completed' fields. Update only the fields provided.
```

### Exit Gemini CLI
```
exit
```

---

## 🧪 Inspection Commands (Inside Gemini CLI)

### List Available Tools
```
/tools
```

### Check Memory
```
/memory
```

### Check Statistics
```
/stats
```

---

## ✅ Verification Commands

### Start the Server
```bash
cd module1-demos/demo-repo
npm start
```

### Test API Endpoints (in another terminal)

#### Get All Todos
```bash
curl http://localhost:3000/api/todos
```

#### Create New Todo
```bash
curl -X POST http://localhost:3000/api/todos \
  -H "Content-Type: application/json" \
  -d '{"task": "New todo item"}'
```

#### Get Single Todo
```bash
curl http://localhost:3000/api/todos/1
```

#### Update Todo (PUT endpoint - after agent adds it)
```bash
curl -X PUT http://localhost:3000/api/todos/1 \
  -H "Content-Type: application/json" \
  -d '{"task": "Updated task", "completed": true}'
```

#### Verify Update
```bash
curl http://localhost:3000/api/todos/1
```

### Run Tests
```bash
cd module1-demos/demo-repo
npm test
```

---

## 🔄 Complete Workflow Sequence

```bash
# 1. Setup (one-time)
cd module1-demos/demo-repo
npm install
export GEMINI_API_KEY="your-api-key-here"

# 2. Inspect repository
ls -la
cat server.js

# 3. Start Gemini CLI
gemini

# 4. Inside Gemini CLI, paste:
# "Examine this repository and tell me what it does. List the main files and their purpose."
# (Wait for response, then paste:)
# "Add a PUT endpoint to update an existing todo. The endpoint should be /api/todos/:id and accept a JSON body with optional 'task' and 'completed' fields. Update only the fields provided."

# 5. Exit Gemini CLI
exit

# 6. Verify changes
cat server.js

# 7. Test the endpoint
npm start
# (In another terminal:)
curl -X PUT http://localhost:3000/api/todos/1 \
  -H "Content-Type: application/json" \
  -d '{"task": "Updated task", "completed": true}'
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

### Check API key is set
```bash
echo $GEMINI_API_KEY
```

### Verify Gemini CLI installation
```bash
which gemini
gemini --version
```
