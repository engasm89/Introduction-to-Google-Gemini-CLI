const http = require('http');

const BASE_URL = 'http://localhost:3000';

function makeRequest(method, path, data = null) {
  return new Promise((resolve, reject) => {
    const options = {
      hostname: 'localhost',
      port: 3000,
      path: path,
      method: method,
      headers: {
        'Content-Type': 'application/json'
      }
    };

    const req = http.request(options, (res) => {
      let body = '';
      res.on('data', (chunk) => { body += chunk; });
      res.on('end', () => {
        try {
          const parsed = body ? JSON.parse(body) : {};
          resolve({ status: res.statusCode, data: parsed });
        } catch (e) {
          resolve({ status: res.statusCode, data: body });
        }
      });
    });

    req.on('error', reject);

    if (data) {
      req.write(JSON.stringify(data));
    }
    req.end();
  });
}

async function runTests() {
  console.log('Running API tests...\n');

  // Test 1: GET all todos
  console.log('Test 1: GET /api/todos');
  const allTodos = await makeRequest('GET', '/api/todos');
  console.log(`Status: ${allTodos.status}, Todos: ${allTodos.data.length}`);
  console.log('✓' + (allTodos.status === 200 ? ' PASSED' : ' FAILED') + '\n');

  // Test 2: POST new todo
  console.log('Test 2: POST /api/todos');
  const newTodo = await makeRequest('POST', '/api/todos', { 
    task: 'Test task from Gemini CLI' 
  });
  console.log(`Status: ${newTodo.status}, Created: ${newTodo.data.task}`);
  console.log('✓' + (newTodo.status === 201 ? ' PASSED' : ' FAILED') + '\n');

  // Test 3: GET single todo
  console.log('Test 3: GET /api/todos/1');
  const singleTodo = await makeRequest('GET', '/api/todos/1');
  console.log(`Status: ${singleTodo.status}, Task: ${singleTodo.data.task}`);
  console.log('✓' + (singleTodo.status === 200 ? ' PASSED' : ' FAILED') + '\n');

  console.log('All tests completed!');
  process.exit(0);
}

// Wait a bit for server to be ready, then run tests
setTimeout(runTests, 1000);

