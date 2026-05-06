const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

// Load environment variables
require('dotenv').config();

app.use(express.json());

// API endpoint that uses environment variables
app.get('/api/data', (req, res) => {
  // Using environment variable for API key (secure)
  const apiKey = process.env.API_KEY;
  
  if (!apiKey) {
    return res.status(500).json({ error: 'API key not configured' });
  }

  // In production, you'd use this API key to make external calls
  // For demo purposes, we just return a success message
  res.json({ 
    message: 'Data retrieved successfully',
    // NOTE: We never expose the actual API key in responses
    keyConfigured: !!apiKey
  });
});

// Health check endpoint
app.get('/health', (req, res) => {
  res.json({ 
    status: 'ok',
    timestamp: new Date().toISOString()
  });
});

// Start server
app.listen(PORT, () => {
  console.log(`Secure API server running on http://localhost:${PORT}`);
  console.log(`Environment: ${process.env.NODE_ENV || 'development'}`);
});

