const express = require('express');
const app = express();
const PORT = 3000;

app.use(express.json());

// Calculator API endpoints
app.post('/api/calculate', (req, res) => {
  const { operation, a, b } = req.body;
  
  if (!operation || a === undefined || b === undefined) {
    return res.status(400).json({ error: 'Missing required fields: operation, a, b' });
  }

  let result;
  
  switch (operation) {
    case 'add':
      result = a + b;
      break;
    case 'subtract':
      result = a - b;
      break;
    case 'multiply':
      result = a * b;
      break;
    case 'divide':
      // FIXED: Added check for division by zero
      if (b === 0) {
        return res.status(400).json({ error: 'Division by zero is not allowed' });
      }
      result = a / b;
      break;
    default:
      return res.status(400).json({ error: 'Invalid operation. Use: add, subtract, multiply, divide' });
  }

  res.json({ operation, a, b, result });
});

// Health check endpoint
app.get('/health', (req, res) => {
  res.json({ status: 'ok' });
});

// Start server
app.listen(PORT, () => {
  console.log(`Calculator API server running on http://localhost:${PORT}`);
});

