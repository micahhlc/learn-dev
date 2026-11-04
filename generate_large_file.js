// Small script to generate large files without hitting AI token limits
const fs = require('fs');

const numLines = 10000;
const output = [];

for (let i = 0; i < numLines; i++) {
  output.push(`Line ${i + 1}: Generated content - This is line ${i + 1} of ${numLines} total lines.`);
}

fs.writeFileSync('generated_output.txt', output.join('\n'));
console.log(`Generated ${numLines} lines successfully!`);