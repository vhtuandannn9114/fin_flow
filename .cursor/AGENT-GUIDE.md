# Activating /dan-flutter Agent in Cursor

## What is /dan-flutter?

`/dan-flutter` is a custom agent that appears in Cursor's agent menu (accessible via `/` in chat). It contains all Flutter/Dart expertise including:

- Clean Architecture patterns
- State management (Bloc, Riverpod)
- Testing strategies
- Performance optimization
- Security best practices

## Installation

### Step 1: Copy Agent Configuration

```bash
# Copy agents.json to your project
cp flutter-cursor-complete/.cursor/agents.json /path/to/your/flutter/project/.cursor/
```

### Step 2: Restart Cursor

Close and reopen Cursor IDE.

### Step 3: Verify Agent is Loaded

1. Open any file in your Flutter project
2. Open Cursor chat (Cmd/Ctrl + L)
3. Type `/` in the chat
4. You should see **dan-flutter** in the agents list

![Agent Menu Example](https://i.imgur.com/example.png)

## Using /dan-flutter

### Invoke the Agent

Simply type `/dan-flutter` followed by your request:

```
/dan-flutter Create a user authentication feature
/dan-flutter Review this code for issues
/dan-flutter How do I test this Bloc?
/dan-flutter Optimize this widget's performance
```

### What It Does

When you use `/dan-flutter`, Cursor:
1. Loads the Flutter expert system prompt
2. Applies all rules and patterns automatically
3. References the architecture guidelines
4. Responds with production-grade code and advice

### Example Sessions

#### Create Feature
```
You: /dan-flutter Create a product catalog with search

Agent will:
✅ Design clean architecture (Domain/Data/Presentation)
✅ Implement state management (Bloc or Riverpod)
✅ Set up dependency injection
✅ Create repository pattern
✅ Write complete test suite
✅ Follow all security and performance rules
```

#### Code Review
```
You: /dan-flutter Review this file

Agent will check:
🔒 Security issues
🏗️ Architecture violations
⚡ Performance problems
🧪 Missing tests
✅ Code quality
```

#### Fix Issues
```
You: /dan-flutter Fix the analyzer errors

Agent will:
✅ Run flutter analyze
✅ Group errors by type
✅ Fix incrementally
✅ Re-verify after each fix
```

## Agent Behavior

### Always Follows

- **Immutability**: Never mutates state
- **Null Safety**: No unsafe `!` on external data
- **Context Safety**: Checks `mounted` after async
- **Disposal**: All controllers disposed
- **State Handling**: Loading, success, error, empty
- **Security**: No secrets, HTTPS only

### Project Structure Enforced

```
lib/
├── core/
│   ├── di/           # Dependency injection
│   ├── router/       # Navigation
│   └── theme/        # Design system
├── features/
│   └── <feature>/
│       ├── data/        # DTOs, repos
│       ├── domain/      # Entities, use cases
│       └── presentation/ # Bloc, pages, widgets
└── main.dart
```

### Code Standards

- Clean Architecture (Domain/Data/Presentation)
- Repository Pattern for data access
- Use Cases for business logic
- Either<Failure, Success> for error handling
- freezed for immutable models
- injectable for DI
- bloc_test for state testing

## Combining with Other Features

### With Rules
The agent **inherits** all rules from `.cursor/rules/`:
- dart-coding-style.md
- dart-patterns.md
- dart-security.md
- etc.

### With Hooks
Hooks still run automatically:
- Auto-format on save
- Security scans
- Secret detection

### With Prompts
You can combine agent with prompts:
```
/dan-flutter @flutter-feature
```

But typically, just use the agent directly:
```
/dan-flutter [your request]
```

## Customizing the Agent

Edit `.cursor/agents.json` to customize:

```json
{
  "agents": [
    {
      "name": "dan-flutter",
      "description": "Your custom description",
      "systemPrompt": "Your custom rules..."
    }
  ]
}
```

Changes take effect after restarting Cursor.

## Troubleshooting

### Agent not showing in menu?

1. Check `.cursor/agents.json` exists
2. Verify JSON is valid (use jsonlint.com)
3. Restart Cursor completely
4. Check Cursor version (agents require recent version)

### Agent not following rules?

The agent loads rules from `systemPrompt` in `agents.json`. Make sure the prompt is comprehensive.

### Want multiple Flutter agents?

Add more to the `agents` array:

```json
{
  "agents": [
    {
      "name": "dan-flutter",
      "description": "General Flutter development"
    },
    {
      "name": "dan-flutter-test",
      "description": "Testing specialist",
      "systemPrompt": "You are a Flutter testing expert..."
    }
  ]
}
```

## Comparison: Agent vs Prompts

| Feature | `/dan-flutter` (Agent) | `@flutter-build` (Prompt) |
|---------|----------------------|--------------------------|
| **Trigger** | `/` in chat | `@` in composer |
| **Scope** | Full conversation context | Single workflow |
| **Customization** | Via agents.json | Via prompt .md file |
| **Best for** | General development | Specific tasks |

**Recommendation**: Use `/dan-flutter` for everything! It's more powerful and context-aware.

## Summary

1. Copy `.cursor/agents.json` to your project
2. Restart Cursor
3. Type `/dan-flutter` in chat
4. Agent handles all Flutter development with best practices

The agent is your Flutter expert that knows clean architecture, state management, testing, and performance optimization!
