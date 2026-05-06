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
  console.log('Running Calculator API tests...\n');
  let passed = 0;
  let failed = 0;

  // Test 1: Addition
  console.log('Test 1: Addition (5 + 3)');
  const addTest = await makeRequest('POST', '/api/calculate', {
    operation: 'add',
    a: 5,
    b: 3
  });
  if (addTest.status === 200 && addTest.data.result === 8) {
    console.log('✓ PASSED\n');
    passed++;
  } else {
    console.log(`✗ FAILED - Expected 8, got ${addTest.data.result}\n`);
    failed++;
  }

  // Test 2: Subtraction
  console.log('Test 2: Subtraction (10 - 4)');
  const subTest = await makeRequest('POST', '/api/calculate', {
    operation: 'subtract',
    a: 10,
    b: 4
  });
  if (subTest.status === 200 && subTest.data.result === 6) {
    console.log('✓ PASSED\n');
    passed++;
  } else {
    console.log(`✗ FAILED - Expected 6, got ${subTest.data.result}\n`);
    failed++;
  }

  // Test 3: Multiplication
  console.log('Test 3: Multiplication (7 * 6)');
  const multTest = await makeRequest('POST', '/api/calculate', {
    operation: 'multiply',
    a: 7,
    b: 6
  });
  if (multTest.status === 200 && multTest.data.result === 42) {
    console.log('✓ PASSED\n');
    passed++;
  } else {
    console.log(`✗ FAILED - Expected 42, got ${multTest.data.result}\n`);
    failed++;
  }

  // Test 4: Division (this will fail due to division by zero bug)
  console.log('Test 4: Division (8 / 0) - Should return error');
  const divTest = await makeRequest('POST', '/api/calculate', {
    operation: 'divide',
    a: 8,
    b: 0
  });
  if (divTest.status === 400 || divTest.data.error) {
    console.log('✓ PASSED - Correctly handled division by zero\n');
    passed++;
  } else {
    console.log(`✗ FAILED - Should return error for division by zero, got: ${JSON.stringify(divTest.data)}\n`);
    failed++;
  }

  // Test 5: Division (normal case)
  console.log('Test 5: Division (15 / 3)');
  const divTest2 = await makeRequest('POST', '/api/calculate', {
    operation: 'divide',
    a: 15,
    b: 3
  });
  if (divTest2.status === 200 && divTest2.data.result === 5) {
    console.log('✓ PASSED\n');
    passed++;
  } else {
    console.log(`✗ FAILED - Expected 5, got ${divTest2.data.result}\n`);
    failed++;
  }

  console.log(`\nTest Results: ${passed} passed, ${failed} failed`);
  
  if (failed > 0) {
    console.log('\nSome tests failed. This is expected - we need to fix the bug!');
    process.exit(1);
  } else {
    console.log('\nAll tests passed!');
    process.exit(0);
  }
}

// Wait a bit for server to be ready, then run tests
setTimeout(runTests, 1000);

