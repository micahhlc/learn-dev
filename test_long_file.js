// This is a test file to check for response stream ending issues
// It's designed to be long enough to potentially trigger the AI response limit

const testFile = {
  name: "Test Long File",
  purpose: "Testing response stream limitations",
  version: "1.0.0"
};

// Generating a large amount of content to test the stream limit
const generateContent = (iterations) => {
  const content = [];
  
  for (let i = 0; i < iterations; i++) {
    content.push({
      id: i,
      data: `This is line ${i} of the test file. It contains some sample data to make the file longer.`,
      timestamp: new Date().toISOString(),
      metadata: {
        index: i,
        total: iterations,
        section: Math.floor(i / 100)
      }
    });
  }
  
  return content;
};

// Create a large array of test data
const testData = generateContent(5000);

// Export the data
module.exports = {
  testFile,
  testData,
  generateContent
};

// Additional content to make the file even longer
const additionalFunctions = {
  function1: (x) => x + 1,
  function2: (x) => x * 2,
  function3: (x) => x - 1,
  function4: (x) => x / 2,
  function5: (x) => x % 2,
  function6: (x) => x ** 2,
  function7: (x) => x ** 0.5,
  function8: (x) => Math.abs(x),
  function9: (x) => Math.max(x, 0),
  function10: (x) => Math.min(x, 100)
};

// More test data
const moreData = [];
for (let i = 0; i < 10000; i++) {
  moreData.push(`Line ${i}: This is additional test content to make the file longer and potentially trigger the response stream ending error.`);
}

// Even more content
const extraContent = {};
for (let i = 0; i < 5000; i++) {
  extraContent[`key_${i}`] = `Value ${i}: This is extra content to further increase the file size and test the AI response limitations.`;
}

// Final export
module.exports = {
  testFile,
  testData,
  generateContent,
  additionalFunctions,
  moreData,
  extraContent
};

// Additional comments and documentation
/**
 * This file is designed to test the AI response stream limitations.
 * It contains:
 * - A large array of test data (5000 items)
 * - Additional functions (10 functions)
 * - More test data (10000 lines)
 * - Extra content (5000 key-value pairs)
 * 
 * Total estimated lines: ~20000+ lines
 * 
 * This should be long enough to potentially trigger the response stream ending error.
 * If the response ends prematurely, it will help us determine if the issue is with:
 * 1. The AI system itself
 * 2. Cline's handling of long files
 * 3. Some other limitation in the system
 */

// End of test file