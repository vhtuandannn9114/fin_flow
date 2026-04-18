# Using /dan-flutter Command in Cursor

## What is /dan-flutter?

`/dan-flutter` is a **custom command** that appears when you type `/` in Cursor chat, similar to `/explain`, `/review`, `/read-branch`.

It activates a Flutter/Dart expert with complete knowledge of:
- ✅ Clean Architecture (Domain/Data/Presentation)
- ✅ State Management (Bloc, Riverpod)
- ✅ Testing (Unit, Widget, Bloc, Golden)
- ✅ Performance Optimization
- ✅ Security Best Practices

---

## Installation

### Step 1: Copy Command File

```bash
# Copy the commands folder to your Flutter project
cp -r .cursor/commands /path/to/your/flutter/project/.cursor/
```

### Step 2: Restart Cursor

Close and reopen Cursor IDE completely.

### Step 3: Verify Command

1. Open Cursor chat (`Cmd/Ctrl + L`)
2. Type `/`
3. Look for **dan-flutter** in the Commands section

---

## Usage

### Invoke the Command

Type `/dan-flutter` followed by your request:

```
/dan-flutter Create user authentication with email/password
/dan-flutter Review this code for issues
/dan-flutter How do I test this Bloc?
/dan-flutter Fix the analyzer errors
/dan-flutter Optimize this widget's performance
```

---

## Example Sessions

### Create Feature

```
You: /dan-flutter Create a product catalog feature with search

Command will:
1. Design clean architecture
   - Domain: Product entity, ProductRepository interface, GetProducts use case
   - Data: ProductDto, API client, ProductRepositoryImpl
   - Presentation: ProductBloc with states/events

2. Implement in correct order
   - Domain → Data → DI → Presentation → UI

3. Write tests
   - Unit tests for use cases
   - Bloc tests for state transitions
   - Widget tests for UI

4. Follow all rules
   - Immutable state
   - Null safety
   - Error handling
   - Proper disposal
```

### Code Review

```
You: /dan-flutter Review this file

Command checks:
🔒 Security: Hardcoded secrets, unsafe !, cleartext HTTP
🏗️ Architecture: Layer violations, dependency direction
⚡ Performance: Expensive work in build(), missing const
🧪 Testing: Missing tests, untested edge cases
✅ Quality: Naming, structure, documentation
```

### Fix Build Errors

```
You: /dan-flutter The analyzer shows errors, fix them

Command will:
1. Run flutter analyze
2. Group errors by type
3. Fix incrementally (one at a time)
4. Re-verify after each fix
5. Report summary
```

### Performance Analysis

```
You: /dan-flutter This widget is laggy, optimize it

Command looks for:
- Missing const constructors
- Expensive work in build()
- ListView instead of ListView.builder
- Undisposed controllers
- Missing RepaintBoundary
- Unnecessary rebuilds
```

---

## What Makes /dan-flutter Special

### Follows Production Patterns

Every response includes:
- Complete, runnable code
- Proper imports
- Error handling with Either<Failure, Success>
- Immutable state patterns
- Comprehensive tests
- Security considerations

### Architecture First

Always implements clean architecture:
```
Domain (Pure Dart)
  ↓
Data (External world)
  ↓
Presentation (Flutter + State)
```

### Testing Included

Provides tests with every feature:
- Unit tests for use cases (100% coverage)
- Bloc tests with bloc_test
- Widget tests with proper mocking
- Golden tests for complex UI

---

## Command Behavior

### ALWAYS Follows

1. **Immutability** - Never mutates state
2. **Null Safety** - No `!` on external data
3. **Context Safety** - Checks `mounted` after async
4. **Disposal** - All controllers disposed
5. **State Handling** - Loading, success, error, empty
6. **Security** - No secrets, HTTPS only

### NEVER Does

1. Use `!` on API responses
2. Hardcode API keys
3. Use `http://` in production
4. Put expensive work in `build()`
5. Forget to dispose controllers
6. Ignore error states

---

## Comparison with Other Commands

| Command | Purpose | When to Use |
|---------|---------|-------------|
| `/dan-flutter` | Flutter expert | Any Flutter development |
| `/explain` | Explain code | Understanding existing code |
| `/review` | Code review | General code review |
| `/read-branch` | Branch context | Git workflow |

**Use /dan-flutter for ALL Flutter work** - it's specialized!

---

## Integration with Other Features

### With Rules

Command inherits all rules from `.cursor/rules/`:
- dart-coding-style.md
- dart-patterns.md
- dart-security.md
- etc.

### With Hooks

Hooks still run automatically:
- Auto-format on save
- Security scans
- Secret detection

### With Skills

Command has access to `.cursor/skills/flutter-dart/` knowledge base.

---

## Troubleshooting

### Command not showing?

**Check:**
1. File exists: `.cursor/commands/dan-flutter.md`
2. Has frontmatter: `---\ndescription: ...\n---`
3. Restart Cursor completely

**Debug:**
```bash
# Verify file
cat .cursor/commands/dan-flutter.md | head -5

# Should show:
# ---
# description: Flutter/Dart expert...
# ---
```

### Command shows but doesn't work?

**Check frontmatter format:**
```markdown
---
description: Your description here
---

(rest of content)
```

**Must have:**
- Three dashes `---` at start and end
- `description:` field
- Blank line after closing `---`

### Want multiple Flutter commands?

Create more command files:

```
.cursor/commands/
  dan-flutter.md           # General development
  dan-flutter-test.md      # Testing specialist
  dan-flutter-perf.md      # Performance expert
```

---

## Advanced Usage

### Combine with @-mentions

```
/dan-flutter @lib/features/auth Review this feature
```

Command gets file context automatically.

### Sequential Commands

```
1. /dan-flutter Create login feature
2. /dan-flutter Test the login bloc
3. /dan-flutter Review for security issues
```

Each command builds on previous context.

---

## Summary

1. Copy `.cursor/commands/dan-flutter.md` to project
2. Restart Cursor
3. Type `/dan-flutter` in chat
4. Get production-grade Flutter code with tests

The command is your Flutter architect, always applying clean architecture, state management best practices, and comprehensive testing! 🚀
