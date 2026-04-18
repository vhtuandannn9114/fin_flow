#!/usr/bin/env node
const { exec } = require('child_process');
const fs = require('fs');

// Read stdin
let input = '';
process.stdin.on('data', chunk => input += chunk);
process.stdin.on('end', () => {
  try {
    const data = JSON.parse(input);
    const filePath = data.path || data.file || '';
    
    if (filePath.endsWith('.dart')) {
      // Auto-format Dart files
      exec(`dart format "${filePath}"`, (error) => {
        if (error) {
          console.error(`Format failed: ${error.message}`);
        }
      });
      
      // Check for unsafe patterns
      const content = fs.readFileSync(filePath, 'utf8');
      
      // Detect unsafe null assertion on API data
      if (/\.(fromJson|fromMap|fromResponse|fromDto)\b[\s\S]{0,300}!(?!mounted|context)/.test(content)) {
        console.warn('⚠️  WARNING: Unsafe ! null assertion detected near JSON parsing');
        console.warn('   Consider using ?? operator instead');
      }
      
      // Detect context after await without mounted check
      if (/await[\s\S]{1,300}(context\.|Navigator\.|ScaffoldMessenger\.of\(context)/.test(content) &&
          !/if\s*\(\s*!?\s*(context\.)?mounted\s*\)/.test(content)) {
        console.warn('⚠️  WARNING: BuildContext used after await without mounted check');
        console.warn('   Add: if (!context.mounted) return;');
      }
      
      // Detect expensive work in build()
      if (/Widget build\(BuildContext[^)]*\)[^{]*\{[\s\S]{0,500}(\.sort\(|\.where\(|jsonDecode\(|RegExp\(|await )/.test(content)) {
        console.warn('⚠️  WARNING: Expensive or async operation in build()');
        console.warn('   Move to initState(), BLoC, or Riverpod notifier');
      }
      
      // Detect hardcoded secrets
      if (/(apiKey|api_key|secret|password|token|bearer|Authorization)['\"]?\s*[:=]\s*['\"][A-Za-z0-9+/=_\-]{8,}/.test(content)) {
        console.error('🚫 ERROR: Hardcoded secret detected!');
        console.error('   Use String.fromEnvironment() or envied package');
      }
      
      // Detect cleartext HTTP
      if (/baseUrl['\"]?\s*[:=]\s*['"]http:\/\//.test(content)) {
        console.error('🚫 ERROR: Cleartext HTTP detected in baseUrl');
        console.error('   Use HTTPS for production');
      }
    }
  } catch (e) {
    // Ignore parse errors
  }
  
  // Pass through original input
  process.stdout.write(input);
});
