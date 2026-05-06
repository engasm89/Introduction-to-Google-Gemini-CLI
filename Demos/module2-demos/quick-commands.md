# Module 2: Quick Command Reference

Ready-to-paste commands for Module 2 demo - Debug-to-Fix Loop.

---

## 🔧 Setup Commands

### Set API Key (if not already set)
```bash
export GEMINI_API_KEY="your-api-key-here"
```

### Verify Setup
```bash
cd module2-demos/demo-repo
npm install
```

---

## 🐛 Step 1: Reproduce the Error

### Show Directory Structure
```bash
cd module2-demos/demo-repo
ls -la
```

### Start the Server (Terminal 1)
```bash
npm start
```

### Run Tests to See the Bug (Terminal 2)
```bash
cd module2-demos/demo-repo
npm test
```

**Expected:** Test 4 fails - division by zero returns Infinity instead of error

---

## 🔍 Step 2: Inspect Tools and State

### Start Gemini CLI
```bash
gemini
```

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

## 🛠️ Step 3: Debug and Fix

### Debug Prompt (paste in Gemini CLI)
```
The calculator API has a bug: division by zero returns Infinity instead of an error. Look at the server.js file, identify the issue, and fix it. Then run the tests to verify the fix works.
```

### Wait for Agent Response
The agent will:
1. Read server.js
2. Identify the division by zero bug
3. Add error handling
4. Run tests to verify

---

## ✅ Step 4: Verify the Fix

### Exit Gemini CLI
```
exit
```

### View Updated Code
```bash
cat server.js
```

**Expected:** Division case now has `if (b === 0)` check

### Restart Server (Terminal 1)
```bash
# Stop current server (Ctrl+C), then:
npm start
```

### Run Tests Again (Terminal 2)
```bash
npm test
```

**Expected:** All tests pass, including division by zero test

---

## 🔄 Complete Workflow Sequence

```bash
# 1. Setup (one-time)
cd module2-demos/demo-repo
npm install
export GEMINI_API_KEY="your-api-key-here"

# 2. Start server in Terminal 1
npm start

# 3. Run tests in Terminal 2 to see the bug
npm test
# (Test 4 should fail - this is expected!)

# 4. Start Gemini CLI
gemini

# 5. Inside Gemini CLI:
/tools
/memory
/stats
# Then paste:
# "The calculator API has a bug: division by zero returns Infinity instead of an error. Look at the server.js file, identify the issue, and fix it. Then run the tests to verify the fix works."

# 6. Exit Gemini CLI after agent fixes it
exit

# 7. Verify the fix
cat server.js
# (Check that division by zero is handled)

# 8. Restart server (Terminal 1)
# Stop with Ctrl+C, then:
npm start

# 9. Run tests again (Terminal 2)
npm test
# (All tests should pass now)
```

---

## 🧪 Test Endpoints Manually

### Test Addition
```bash
curl -X POST http://localhost:3000/api/calculate \
  -H "Content-Type: application/json" \
  -d '{"operation": "add", "a": 5, "b": 3}'
```

### Test Subtraction
```bash
curl -X POST http://localhost:3000/api/calculate \
  -H "Content-Type: application/json" \
  -d '{"operation": "subtract", "a": 10, "b": 4}'
```

### Test Multiplication
```bash
curl -X POST http://localhost:3000/api/calculate \
  -H "Content-Type: application/json" \
  -d '{"operation": "multiply", "a": 7, "b": 6}'
```

### Test Division (normal)
```bash
curl -X POST http://localhost:3000/api/calculate \
  -H "Content-Type: application/json" \
  -d '{"operation": "divide", "a": 15, "b": 3}'
```

### Test Division by Zero (should return error after fix)
```bash
curl -X POST http://localhost:3000/api/calculate \
  -H "Content-Type: application/json" \
  -d '{"operation": "divide", "a": 8, "b": 0}'
```

**Before fix:** Returns `{"result": Infinity}`  
**After fix:** Returns `{"error": "Division by zero is not allowed"}` with status 400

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

### Reset to buggy version
If you need to restore the original buggy code:
```bash
cd module2-demos/demo-repo
git checkout server.js  # if using git
# Or manually remove the division by zero check
```

### Check API key is set
```bash
echo $GEMINI_API_KEY
```

### View test file
```bash
cat test.js
```

---

## 📝 Inspection Commands Reference

### View server.js (before fix)
```bash
cat server.js
```
**Look for:** Line 28-29 should have division without zero check

### View server.js (after fix)
```bash
cat server.js
```
**Look for:** Division case should have:
```javascript
case 'divide':
  if (b === 0) {
    return res.status(400).json({ error: 'Division by zero is not allowed' });
  }
  result = a / b;
  break;
```

---

## 🎯 Key Points

1. **Reproduce first** - Always run tests to see the actual error
2. **Inspect tools** - Use `/tools`, `/memory`, `/stats` to understand agent capabilities
3. **Let agent debug** - Give clear problem description, let agent work
4. **Verify yourself** - Always check the fix works by running tests again
5. **Review changes** - Look at what the agent changed before accepting
