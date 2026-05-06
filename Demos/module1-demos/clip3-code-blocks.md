# Clip 3: Ready-to-Copy Code Blocks

**Instructions:** Copy each code block below and paste it into your terminal when indicated in the script.

---

## CODE BLOCK 1: Show Directory Structure

```bash
ls -la
```

**Comment:** Lists all files and directories in the current location, showing hidden files and detailed permissions.

---

## CODE BLOCK 2: Show package.json

```bash
cat package.json
```

**Comment:** Displays the contents of package.json file, showing project dependencies and scripts.

---

## CODE BLOCK 3: Show server.js (Initial Version)

```bash
cat server.js
```

**Comment:** Displays the initial server.js file content before the agent makes changes. Shows the Express API with GET and POST endpoints.

---

## CODE BLOCK 4: Start Gemini CLI

```bash
gemini
```

**Comment:** Starts an interactive Gemini CLI session where you can have a conversation with the AI agent.

---

## CODE BLOCK 5: Agent Prompt - Inspect Repository

```
Examine this repository and tell me what it does. List the main files and their purpose.
```

**Comment:** This prompt asks the agent to read and analyze the repository files, then explain what the project does and list the main files with their purposes.

---

## CODE BLOCK 6: Agent Prompt - Request PUT Endpoint

```
Add a PUT endpoint to update an existing todo. The endpoint should be /api/todos/:id and accept a JSON body with optional 'task' and 'completed' fields. Update only the fields provided.
```

**Comment:** This prompt requests the agent to add a new PUT endpoint that allows updating existing todos. The endpoint should accept partial updates (only the fields provided in the request body).

---

## CODE BLOCK 7: Exit Gemini CLI

```
exit
```

**Comment:** Exits the interactive Gemini CLI session and returns to the regular terminal prompt.

---

## CODE BLOCK 8: Show Updated server.js

```bash
cat server.js
```

**Comment:** Displays the updated server.js file after the agent has added the PUT endpoint. This shows the changes the agent made.

---

## CODE BLOCK 9: Start the Server

```bash
npm start
```

**Comment:** Starts the Express server on port 3000. The server will run in the foreground, so you'll need a new terminal for the next commands.

---

## CODE BLOCK 10: Test PUT Endpoint - Update Todo

```bash
curl -X PUT http://localhost:3000/api/todos/1 \
  -H "Content-Type: application/json" \
  -d '{"task": "Updated task", "completed": true}'
```

**Comment:** Sends a PUT request to update todo with ID 1. Updates both the task text and completed status. The backslash allows the command to span multiple lines for readability.

---

## CODE BLOCK 11: Verify the Update

```bash
curl http://localhost:3000/api/todos/1
```

**Comment:** Sends a GET request to retrieve todo with ID 1, verifying that the PUT endpoint successfully updated the todo item.

---

## COMPLETE COMMAND SEQUENCE (For Reference)

Copy these in order if you want to run everything at once:

```bash
# Navigate to demo repo
cd module1-demos/demo-repo

# Show directory structure
ls -la

# Show package.json
cat package.json

# Show initial server.js
cat server.js

# Start Gemini CLI
gemini

# Then paste these prompts in the Gemini CLI:
# Prompt 1:
Examine this repository and tell me what it does. List the main files and their purpose.

# Prompt 2 (after agent responds):
Add a PUT endpoint to update an existing todo. The endpoint should be /api/todos/:id and accept a JSON body with optional 'task' and 'completed' fields. Update only the fields provided.

# Exit Gemini CLI
exit

# Show updated server.js
cat server.js

# Start server (in one terminal)
npm start

# Test PUT endpoint (in another terminal)
curl -X PUT http://localhost:3000/api/todos/1 \
  -H "Content-Type: application/json" \
  -d '{"task": "Updated task", "completed": true}'

# Verify the update
curl http://localhost:3000/api/todos/1
```

**Comment:** Complete sequence of all commands needed for the demo. Use this as a reference, but follow the script timing for the actual recording.

---

## EXPECTED OUTPUTS

### After Code Block 1 (ls -la):
You should see files like: package.json, server.js, test.js, README.md, .gitignore, node_modules/

### After Code Block 2 (cat package.json):
You should see JSON with name, version, scripts, and dependencies (express)

### After Code Block 3 (cat server.js):
You should see the Express server code with GET and POST endpoints, but NO PUT endpoint yet

### After Code Block 4 (gemini):
You should see the Gemini CLI prompt, ready for input

### After Code Block 5 (inspect prompt):
Agent should read files and respond with an analysis of the repository

### After Code Block 6 (PUT endpoint prompt):
Agent should read server.js, add the PUT endpoint, and show you the changes

### After Code Block 8 (cat server.js after changes):
You should now see a PUT endpoint added (around line 40-50)

### After Code Block 9 (npm start):
Server should start and show: "Todo API server running on http://localhost:3000"

### After Code Block 10 (PUT request):
Should return JSON with the updated todo: {"id":1,"task":"Updated task","completed":true}

### After Code Block 11 (GET request):
Should return the same updated todo, confirming the PUT worked

---

## TROUBLESHOOTING

**If Code Block 4 (gemini) doesn't work:**
- Check: `echo $GEMINI_API_KEY` (should show your key)
- Verify: `gemini --version` (should show version number)

**If Code Block 9 (npm start) fails:**
- Check: `lsof -i :3000` (port might be in use)
- Verify: `npm install` was run in the demo-repo directory

**If Code Block 10 or 11 (curl) fails:**
- Make sure server is running (Code Block 9)
- Check server output for errors
- Verify URL: http://localhost:3000/api/todos/1

