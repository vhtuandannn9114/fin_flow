---
name: flutter-dart
description: Complete Flutter/Dart development including state management (Bloc, Riverpod), clean architecture, navigation, dependency injection, testing, and performance optimization. Use for mobile, web, and desktop app development.
origin: Community
---

# Flutter & Dart Skill

Production-ready Flutter development with modern patterns and best practices.

## When to Use

- Building Flutter apps (mobile, web, desktop)
- Implementing state management (Bloc, Cubit, Riverpod)
- Setting up clean architecture
- Writing tests (unit, widget, integration)
- Performance optimization
- Debugging Flutter issues
- Configuring CI/CD for Flutter

## Quick Reference

### Project Structure

```
lib/
├── core/
│   ├── di/           # get_it + injectable
│   ├── router/       # go_router
│   ├── theme/        # Material theme
│   └── utils/        # Extensions, helpers
├── features/
│   └── <feature>/
│       ├── data/        # DTOs, data sources, repo impl
│       ├── domain/      # Entities, interfaces, use cases
│       └── presentation/
│           ├── bloc/    # State management
│           ├── pages/   # Screens
│           └── widgets/ # Reusable components
└── main.dart
```

### State Management Patterns

**Bloc/Cubit** (flutter_bloc ^8):
```dart
@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._loginUseCase) : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
  }
  
  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _loginUseCase(event.email, event.password);
    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (user) => emit(AuthSuccess(user)),
    );
  }
}
```

**Riverpod** (riverpod ^2):
```dart
@riverpod
Future<List<User>> users(UsersRef ref) async {
  return ref.watch(userRepoProvider).getAll();
}

// Notifier for complex state
@riverpod
class CartNotifier extends _$CartNotifier {
  @override
  List<CartItem> build() => [];

  void addItem(Product product) {
    state = [...state, CartItem(product: product, quantity: 1)];
  }
}
```

### Clean Architecture Layers

**Domain** (pure Dart):
```dart
// Entity
@freezed
class User with _$User {
  const factory User({
    required String id,
    required String name,
    required String email,
  }) = _User;
}

// Repository interface
abstract class UserRepository {
  Future<Either<Failure, User>> getUserById(String id);
}

// Use case
@injectable
class GetUserById {
  const GetUserById(this._repository);
  final UserRepository _repository;
  Future<Either<Failure, User>> call(String id) => _repository.getUserById(id);
}
```

**Data**:
```dart
// DTO
@JsonSerializable()
class UserDto {
  factory UserDto.fromJson(Map<String, dynamic> json) => _$UserDtoFromJson(json);
  User toDomain() => User(id: id, name: name, email: email);
}

// Repository implementation
@LazySingleton(as: UserRepository)
class UserRepositoryImpl implements UserRepository {
  const UserRepositoryImpl(this._remote, this._local);
  
  @override
  Future<Either<Failure, User>> getUserById(String id) async {
    try {
      final dto = await _remote.getUser(id);
      return Right(dto.toDomain());
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Error'));
    }
  }
}
```

## Critical Rules

### BuildContext After Async
```dart
Future<void> _load() async {
  final data = await repo.fetch();
  if (!context.mounted) return;     // ← ALWAYS check
  Navigator.of(context).push(...);
}
```

### Null Safety
```dart
// ❌ WRONG
final name = json['name'] as String!;

// ✅ CORRECT
final name = json['name'] as String? ?? 'Unknown';
```

### Dispose Controllers
```dart
@override
void dispose() {
  _animController.dispose();
  _textController.dispose();
  super.dispose();
}
```

### Immutable State
```dart
// ❌ WRONG
state.items.add(item);

// ✅ CORRECT
emit(state.copyWith(items: [...state.items, item]));
```

## Common Packages

```yaml
dependencies:
  flutter_bloc: ^8.1.6
  flutter_riverpod: ^2.5.1
  go_router: ^14.0.0
  get_it: ^7.7.0
  injectable: ^2.4.4
  freezed_annotation: ^2.4.1
  json_annotation: ^4.9.0
  dio: ^5.6.0
  dartz: ^0.10.1

dev_dependencies:
  bloc_test: ^9.1.7
  mocktail: ^1.0.4
  build_runner: ^2.4.11
  freezed: ^2.5.2
  json_serializable: ^6.8.0
  injectable_generator: ^2.6.2
```

## Build Commands

```bash
flutter pub get
flutter analyze
dart run build_runner build --delete-conflicting-outputs
flutter test --coverage
flutter build apk --release
```

## Testing

Target: **80% coverage overall**, **90% domain layer**

```dart
// Unit test
test('GetUserById returns User on success', () async {
  when(() => mockRepo.getUserById('1'))
      .thenAnswer((_) async => Right(tUser));
  
  final result = await useCase('1');
  
  expect(result, Right(tUser));
});

// Bloc test
blocTest<AuthBloc, AuthState>(
  'emits [Loading, Success] on login',
  build: () => AuthBloc(mockLoginUseCase),
  act: (bloc) => bloc.add(LoginRequested('a@b.com', 'pass')),
  expect: () => [AuthLoading(), AuthSuccess(tUser)],
);

// Widget test
testWidgets('shows error on failure', (tester) async {
  await tester.pumpWidget(MaterialApp(home: LoginPage()));
  expect(find.text('Error'), findsOneWidget);
});
```

## Performance

- Use `const` constructors everywhere
- `ListView.builder` for dynamic lists
- `RepaintBoundary` around animations
- Check `mounted` after async
- Dispose controllers properly

## Security

- Never hardcode API keys
- Use `String.fromEnvironment('API_KEY')`
- Always HTTPS in production
- Validate all user input
- Use flutter_secure_storage for tokens

## When Asked to Create a Feature

1. **Domain layer** — entities, repository interface, use cases
2. **Data layer** — DTOs, data sources, repository impl
3. **DI registration** — injectable annotations
4. **Presentation** — Bloc/Cubit or Riverpod notifier
5. **UI** — pages and widgets
6. **Navigation** — add routes
7. **Tests** — unit, bloc, widget tests

Always run `flutter analyze` and `dart run build_runner build` after each layer.
