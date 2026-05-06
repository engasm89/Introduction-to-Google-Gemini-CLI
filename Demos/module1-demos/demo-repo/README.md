# Todo API Demo

A simple Node.js Express API for demonstrating Gemini CLI capabilities.

## Setup

```bash
npm install
```

## Run

```bash
npm start
```

Server runs on http://localhost:3000

## Test

In another terminal:
```bash
npm test
```

## API Endpoints

- `GET /api/todos` - Get all todos
- `GET /api/todos/:id` - Get a specific todo
- `POST /api/todos` - Create a new todo (requires `task` in body)

