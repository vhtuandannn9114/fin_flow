#!/usr/bin/env node

let input = '';
process.stdin.on('data', chunk => input += chunk);
process.stdin.on('end', () => {
  try {
    const data = JSON.parse(input);
    const command = data.command || '';
    
    // Block git --no-verify
    if (/git\s+commit.*--no-verify/.test(command)) {
      console.error('🚫 BLOCKED: git commit --no-verify');
      console.error('   This bypasses pre-commit hooks and is not allowed');
      console.error('   Fix issues and commit normally');
      process.exit(1);
    }
    
    if (/git\s+push.*--no-verify/.test(command)) {
      console.error('🚫 BLOCKED: git push --no-verify');
      console.error('   This bypasses pre-push hooks and is not allowed');
      process.exit(1);
    }
    
    // Warn on flutter build without dart-define when .env exists
    if (/flutter\s+build/.test(command) && !command.includes('--dart-define')) {
      const fs = require('fs');
      if (fs.existsSync('.env') || fs.existsSync('.env.local')) {
        console.warn('⚠️  WARNING: Building without --dart-define');
        console.warn('   Did you mean to pass environment variables?');
        console.warn('   Example: flutter build apk --dart-define=API_KEY=$API_KEY');
      }
    }
    
    // Warn on flutter pub get without lockfile
    if (/flutter\s+pub\s+get/.test(command)) {
      const fs = require('fs');
      if (!fs.existsSync('pubspec.lock')) {
        console.warn('⚠️  No pubspec.lock found - first install will create one');
      }
    }
    
  } catch (e) {
    // Ignore parse errors
  }
  
  // Pass through
  process.stdout.write(input);
});
