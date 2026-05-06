# Introduction to Google Gemini CLI

**Author:** Ashraf AlMadhoun  
**Platform:** Pluralsight (2026)

## Overview

This course introduces Google Gemini CLI, teaching you how to leverage AI-powered command-line tools for development workflows. Through hands-on demos across three modules, you'll learn installation, configuration, code generation, debugging, and team collaboration with Gemini CLI.

## Folder Structure

```
Introduction-to-Google-Gemini-CLI/
├── Demos/
│   ├── module1-demos/
│   │   ├── demo-repo/               # Node.js sample project (server.js, test.js)
│   │   ├── clip3-code-blocks.md     # Code snippets reference
│   │   ├── clip3-terminal.html      # Terminal session recording
│   │   ├── module1-demo-scripts.md  # Demo walkthrough scripts
│   │   ├── module1-step-by-step-instructions.md
│   │   ├── quick-commands.md        # Quick command reference
│   │   ├── setup.sh                 # Environment setup script
│   │   └── README.md
│   ├── module2-demos/
│   │   ├── demo-repo/               # Node.js project with bug-fix demos
│   │   ├── clip3-terminal.html      # Terminal session recording
│   │   ├── quick-commands.md        # Quick command reference
│   │   └── setup.sh                 # Environment setup script
│   └── module3-demos/
│       ├── demo-repo/               # Node.js project with team config
│       ├── quick-commands.md        # Quick command reference
│       └── setup.sh                 # Environment setup script
├── .gitignore
└── README.md
```

## Getting Started

1. Clone this repository:
   ```bash
   git clone <repo-url>
   cd Introduction-to-Google-Gemini-CLI
   ```

2. Install Google Gemini CLI:
   ```bash
   npm install -g @anthropic/gemini-cli
   ```

3. Navigate to a module's demo-repo and set up:
   ```bash
   cd Demos/module1-demos
   chmod +x setup.sh
   ./setup.sh
   ```

4. Follow the `quick-commands.md` in each module for guided exercises.

## Prerequisites

- Node.js 18+ and npm
- Google Cloud account with Gemini API access
- Basic command-line proficiency
- Familiarity with JavaScript/Node.js

## License

For educational use only. Course materials are part of the Pluralsight platform.
