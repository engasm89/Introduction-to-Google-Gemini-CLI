# Module 1 Demo Materials

Complete demo preparation materials for Module 1: Getting Started with Gemini CLI as Your Local AI Agent.

## Files Overview

### Demo Repository
- **`demo-repo/`** - Working sample project (Todo API) for Clip 3 demonstration
  - `package.json` - Node.js project configuration
  - `server.js` - Express API server (initial version, agent will modify)
  - `test.js` - Simple API tests
  - `README.md` - Project documentation
  - `.gitignore` - Git ignore rules

### Documentation Files
- **`module1-demo-scripts.md`** - Complete scripts with intro/outro sentences for all 3 clips
- **`module1-speaker-notes.md`** - Detailed speaker notes with timing, talking points, and recording tips
- **`module1-step-by-step-instructions.md`** - Step-by-step instructions for recording each clip

## Quick Start

1. **Set up demo repository:**
   ```bash
   cd module1-demos/demo-repo
   npm install
   npm start  # Test that it works
   ```

2. **Set up Gemini CLI:**
   ```bash
   npm install -g @google/generative-ai-cli
   export GEMINI_API_KEY="your-api-key-here"
   gemini --version  # Verify installation
   ```

3. **Review scripts:**
   - Read `module1-demo-scripts.md` for what to say
   - Read `module1-speaker-notes.md` for timing and tips
   - Follow `module1-step-by-step-instructions.md` during recording

## Module 1 Structure

### Clip 1: Introduction to Gemini CLI as an Agent (~4 min)
- Conceptual overview
- ReAct loop explanation
- Built-in tools and MCP overview
- **No code execution needed**

### Clip 2: Installing and Authenticating (~4 min)
- Installation commands
- Authentication setup
- Verification and sanity checks
- **All commands provided in scripts**

### Clip 3: First Agent-Assisted Workflow (~4 min)
- Repository inspection
- Agent making changes
- Verification and testing
- Safety discussion
- **Uses demo-repo/ directory**

## Recording Checklist

### Before Recording
- [ ] Demo repo tested and working
- [ ] Gemini CLI installed and authenticated
- [ ] API key set in environment
- [ ] Scripts reviewed
- [ ] Screen recording software ready
- [ ] Terminal font size appropriate (18-20pt)

### During Recording
- [ ] Follow scripts for consistency
- [ ] Show actual terminal output
- [ ] Explain commands as you execute
- [ ] Pause for viewers to read output
- [ ] Include intro and outro for each clip

### After Recording
- [ ] Verify all commands executed successfully
- [ ] Check audio quality
- [ ] Verify screen is readable
- [ ] Confirm timing matches targets (4 min per clip)

## Objectives Coverage

✅ **Clip 1 Objectives:**
- Define what Gemini CLI is and where it fits
- Explain ReAct loop (prompt → tool selection → execution → result)
- Identify built-in tool categories and MCP

✅ **Clip 2 Objectives:**
- Install CLI and set up authentication
- Verify active model/endpoint
- Run simple request confirmation
- Perform sanity checks

✅ **Clip 3 Objectives:**
- Inspect a repo
- Request a small change
- Agent chooses tools safely
- Apply changes via file read/write + terminal execution
- Verify via command/test
- Call out safety boundaries

## Notes

- All code is working and tested
- Commands are platform-agnostic (macOS/Linux/Windows variations provided)
- Safety considerations are emphasized
- Timing targets: ~4 minutes per clip (12 minutes total for Module 1)

## Support

If you encounter issues:
1. Check `module1-step-by-step-instructions.md` troubleshooting section
2. Verify all prerequisites are met
3. Test commands independently before recording

