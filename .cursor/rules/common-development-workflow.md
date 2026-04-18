---
description: "Flutter development workflow: feature development, debugging, code review, release process"
alwaysApply: true
---
# Flutter Development Workflow

## Feature Development Process

### 1. Planning Phase
- Define acceptance criteria
- Identify data requirements (API endpoints, models)
- Sketch UI flow and navigation
- List edge cases (error states, loading states, empty states)

### 2. Implementation Order

**Always implement in this order:**

1. **Domain Layer** (pure Dart, no Flutter dependencies):
   - Entities (with freezed)
   - Repository interfaces
   - Use cases
   - Failure types

2. **Data Layer**:
   - DTOs with json_serializable
   - Remote data sources (API clients)
   - Local data sources (cache, database)
   - Repository implementations

3. **DI Registration**:
   - Add @injectable annotations
   - Run `dart run build_runner build`
   - Verify getIt registration

4. **Presentation Layer**:
   - BLoC/Cubit or Riverpod notifiers
   - Define states and events
   - Implement business logic

5. **UI Layer**:
   - Pages (screens)
   - Widgets (components)
   - Navigation (routes)

6. **Tests**:
   - Unit tests for use cases (100% coverage)
   - Repository tests
   - BLoC tests for all state transitions
   - Widget tests for key UI states

### 3. Checkpoints

After each layer, run:
```bash
flutter analyze
dart run build_runner build --delete-conflicting-outputs
flutter test
```

## Debugging Workflow

### Common Issues

**Build Errors:**
```bash
# Clean and rebuild
flutter clean
flutter pub get
dart run build_runner clean
dart run build_runner build --delete-conflicting-outputs
```

**State Not Updating:**
- Check if state is immutable (using copyWith)
- Verify BLoC emit() is called
- Check if widget is wrapped in BlocBuilder/Consumer

**Navigation Issues:**
- Verify route is registered in router
- Check if context.mounted after async
- Ensure route parameters are passed correctly

**Tests Failing:**
- Check if mocks are configured correctly
- Verify setUp/tearDown are cleaning state
- Ensure await on async operations

### Flutter DevTools

```bash
# Run in debug mode
flutter run

# Open DevTools
flutter pub global activate devtools
flutter pub global run devtools
```

Use DevTools for:
- **Inspector**: Widget tree, layout issues
- **Performance**: Frame rendering, jank detection
- **Memory**: Leak detection
- **Network**: API call inspection
- **Logging**: Console output

## Code Review Checklist

Before submitting PR:

### Architecture
- [ ] Follows feature-first structure
- [ ] Layer boundaries respected (no UI in domain)
- [ ] Repository pattern used
- [ ] DI configured correctly

### Code Quality
- [ ] No hardcoded values (use constants)
- [ ] Functions < 50 lines
- [ ] Files < 600 lines
- [ ] Meaningful names
- [ ] No deep nesting (> 4 levels)

### Flutter Best Practices
- [ ] `const` used on static widgets
- [ ] `mounted` checked after async
- [ ] Controllers disposed
- [ ] No unsafe `!` on external data
- [ ] Immutable state patterns

### Testing
- [ ] Unit tests for use cases
- [ ] BLoC tests for state transitions
- [ ] Widget tests for UI states
- [ ] Coverage ≥ 80%

### Security
- [ ] No hardcoded secrets
- [ ] HTTPS for production
- [ ] Input validation
- [ ] Sensitive files in .gitignore

## Release Workflow

### Pre-Release Checklist

- [ ] All tests passing
- [ ] Flutter analyze clean
- [ ] Coverage ≥ 80%
- [ ] Performance profiled (no jank)
- [ ] Memory leaks checked
- [ ] Deep links tested
- [ ] Push notifications tested (if applicable)
- [ ] Crash reporting configured

### Version Bump

```yaml
# pubspec.yaml
version: 1.2.3+4  # version+build_number
```

### Android Release

```bash
# Build release APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release

# Analyze size
flutter build apk --analyze-size
```

### iOS Release

```bash
# Build for iOS
flutter build ios --release

# Archive in Xcode
open ios/Runner.xcworkspace
```

### Web Release

```bash
flutter build web --release
```

## Git Workflow

### Branch Naming

- `feature/user-authentication`
- `fix/login-crash`
- `refactor/state-management`
- `test/user-repository`

### Commit Messages

```
feat: add user authentication with Bloc

- Implement login/logout flows
- Add secure token storage
- Create auth repository and use cases
- Write unit and widget tests

Closes #123
```

### Pre-Commit Hook

```bash
#!/bin/sh
flutter analyze
flutter test
dart format --set-exit-if-changed .
```

## CI/CD Pipeline

### GitHub Actions Example

```yaml
name: Flutter CI

on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.x'
      
      - name: Install dependencies
        run: flutter pub get
      
      - name: Run analyzer
        run: flutter analyze
      
      - name: Run tests
        run: flutter test --coverage
      
      - name: Upload coverage
        uses: codecov/codecov-action@v3
        with:
          files: coverage/lcov.info
```

## Documentation

### Code Documentation

```dart
/// Authenticates user with email and password.
///
/// Returns [Right<User>] on success or [Left<Failure>] on error.
///
/// Throws [NetworkFailure] if connection fails.
/// Throws [ServerFailure] if server returns error.
@injectable
class LoginUseCase {
  const LoginUseCase(this._repository);
  final AuthRepository _repository;
  
  Future<Either<Failure, User>> call(String email, String password) {
    return _repository.login(email, password);
  }
}
```

### README.md Structure

```markdown
# Project Name

## Features
- Feature 1
- Feature 2

## Architecture
- Clean Architecture
- State Management: Bloc/Riverpod
- DI: get_it + injectable

## Setup
1. Clone repo
2. Run `flutter pub get`
3. Run `dart run build_runner build`
4. Create `.env` file
5. Run `flutter run`

## Testing
flutter test --coverage

## Building
flutter build apk --release
```
