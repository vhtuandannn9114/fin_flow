#!/usr/bin/env node

let input = '';
process.stdin.on('data', chunk => input += chunk);
process.stdin.on('end', () => {
  try {
    const data = JSON.parse(input);
    const prompt = data.prompt || data.message || '';
    
    // Secret patterns
    const secretPatterns = [
      { pattern: /AKIA[0-9A-Z]{16}/, name: 'AWS Access Key' },
      { pattern: /ghp_[a-zA-Z0-9]{36}/, name: 'GitHub Personal Access Token' },
      { pattern: /sk_live_[a-zA-Z0-9]{24,}/, name: 'Stripe Live Key' },
      { pattern: /sk_test_[a-zA-Z0-9]{24,}/, name: 'Stripe Test Key' },
      { pattern: /-----BEGIN (RSA |)PRIVATE KEY-----/, name: 'Private Key' },
      { pattern: /AIza[0-9A-Za-z\-_]{35}/, name: 'Google API Key' },
    ];
    
    for (const { pattern, name } of secretPatterns) {
      if (pattern.test(prompt)) {
        console.error('🚫 BLOCKED: Secret detected in prompt!');
        console.error(`   Type: ${name}`);
        console.error('   Remove the secret before submitting');
        process.exit(1);
      }
    }
    
    // Generic secret pattern (high entropy strings)
    const highEntropyPattern = /['"][A-Za-z0-9+/=_\-]{32,}['"]/g;
    const matches = prompt.match(highEntropyPattern);
    
    if (matches && matches.length > 0) {
      console.warn('⚠️  WARNING: High-entropy string detected in prompt');
      console.warn('   This might be a secret or token');
      console.warn('   Matches:', matches.slice(0, 3).join(', '));
    }
    
  } catch (e) {
    // Ignore parse errors
  }
  
  // Pass through
  process.stdout.write(input);
});
