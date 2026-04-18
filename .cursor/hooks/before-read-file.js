#!/usr/bin/env node

let input = '';
process.stdin.on('data', chunk => input += chunk);
process.stdin.on('end', () => {
  try {
    const data = JSON.parse(input);
    const filePath = data.path || data.file || '';
    
    // Sensitive file patterns
    const sensitivePatterns = [
      /\.env$/,
      /\.env\./,
      /\.key$/,
      /\.pem$/,
      /key\.properties$/,
      /GoogleService-Info\.plist$/,
      /google-services\.json$/,
      /credentials/i,
      /secret/i,
    ];
    
    const isSensitive = sensitivePatterns.some(pattern => pattern.test(filePath));
    
    if (isSensitive) {
      console.warn('⚠️  WARNING: Reading sensitive file');
      console.warn(`   File: ${filePath}`);
      console.warn('   Ensure secrets are not logged or exposed in responses');
    }
    
  } catch (e) {
    // Ignore parse errors
  }
  
  // Pass through
  process.stdout.write(input);
});
