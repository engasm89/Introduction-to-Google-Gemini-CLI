# Calculator API Demo

A simple Node.js Express API for performing basic calculations. This demo includes an intentional bug for debugging practice.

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

- `POST /api/calculate` - Perform calculation
  - Body: `{ "operation": "add|subtract|multiply|divide", "a": number, "b": number }`
  - Returns: `{ "operation": "...", "a": ..., "b": ..., "result": ... }`

- `GET /health` - Health check endpoint

## Known Issue

There's a bug in the division operation - can you find it?

