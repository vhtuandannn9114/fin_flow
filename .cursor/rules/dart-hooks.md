---
description: "Flutter/Dart development hooks: auto-format, analyzer checks, security scans"
---
# Flutter Development Hooks

## After File Edit

### Auto-format Dart files
```bash
# Format on save
dart format <file>
```

### Run analyzer checks
```bash
# Check for errors
flutter analyze --no-fatal-infos
```

### Security patterns to detect
- Hardcoded API keys: `(apiKey|api_key|secret|password|token)\s*[:=]\s*['"][A-Za-z0-9+/=_\-]{8,}`
- Cleartext HTTP: `http://` in baseUrl
- Unsafe null assertions: `!` in `.fromJson` or API parsing

## Before Shell Execution

### Block dangerous commands
- `git commit --no-verify` — bypasses pre-commit hooks
- `flutter build` without `--dart-define` when secrets are needed

## Before Submit Prompt

### Detect secrets in chat
Check for patterns:
- AWS keys: `AKIA[0-9A-Z]{16}`
- GitHub tokens: `ghp_[a-zA-Z0-9]{36}`
- Generic secrets: `sk_live_`, `sk_test_`

## Common Hook Triggers

| Event | Hook | Action |
|-------|------|--------|
| File save | `after-file-edit` | Format + analyze |
| Git commit | `pre-commit` | Run tests |
| Before shell | `before-shell-execution` | Block unsafe commands |
| Before prompt | `before-submit-prompt` | Scan for secrets |
