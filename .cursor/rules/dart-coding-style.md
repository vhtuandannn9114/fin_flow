---
description: "Flutter/Dart coding style: immutability, null safety, const constructors, file organization"
alwaysApply: true
---
# Flutter/Dart Coding Style

## Immutability (CRITICAL)

ALWAYS create new objects, NEVER mutate state directly:

```dart
// ❌ WRONG — mutates state in-place
void addItem(Item item) {
  state.items.add(item);  // mutates existing list
}

// ✅ CORRECT — creates new state
void addItem(Item item) {
  emit(state.copyWith(items: [...state.items, item]));
}
```

For BLoC/Cubit: Always use `emit()` with new state objects.
For Riverpod: Return new state from notifier methods.

Rationale: Immutable state prevents bugs, enables time-travel debugging, and ensures UI rebuilds correctly.

## Null Safety (CRITICAL)

ALWAYS handle nullability explicitly:

```dart
// ❌ WRONG — crash risk
final name = json['name'] as String!;
final user = users.firstWhere((u) => u.id == id);

// ✅ CORRECT
final name = json['name'] as String? ?? 'Unknown';
final user = users.firstWhereOrNull((u) => u.id == id);
```

Never use `!` on:
- API responses or JSON data
- User input
- Query results
- Any external data source

Only use `!` when you have compile-time guarantees (e.g., required constructor parameters).

## Const Constructors (HIGH PRIORITY)

ALWAYS use `const` where possible:

```dart
// ❌ WRONG — creates new widget every build
Text('Hello')
SizedBox(height: 16)
Padding(padding: EdgeInsets.all(8))

// ✅ CORRECT — reuses widget instance
const Text('Hello')
const SizedBox(height: 16)
const Padding(padding: EdgeInsets.all(8))
```

Rationale: `const` widgets are created once and reused, dramatically reducing rebuilds and memory pressure.

## File Organization

FOLLOW feature-first structure:

```
lib/
├── core/           # Shared infrastructure
│   ├── di/         # Dependency injection
│   ├── router/     # Navigation
│   ├── theme/      # Design system
│   └── utils/      # Extensions, helpers
├── features/       # Business features
│   └── <feature>/
│       ├── data/        # DTOs, data sources, repo impl
│       ├── domain/      # Entities, interfaces, use cases
│       └── presentation/
│           ├── bloc/    # State management
│           ├── pages/   # Screens
│           └── widgets/ # Components
└── main.dart
```

File size guidelines:
- Target: 200-300 lines
- Warning: 400+ lines (consider splitting)
- Maximum: 600 lines (must split)

Extract sub-widgets and utilities from large files.

## Error Handling

ALWAYS handle errors at boundaries:

```dart
// ❌ WRONG — unhandled errors
Future<User> getUser(String id) async {
  final response = await dio.get('/users/$id');
  return User.fromJson(response.data);
}

// ✅ CORRECT — Either for error handling
Future<Either<Failure, User>> getUser(String id) async {
  try {
    final response = await dio.get('/users/$id');
    return Right(User.fromJson(response.data));
  } on DioException catch (e) {
    return Left(ServerFailure(e.message ?? 'Unknown error'));
  } catch (e) {
    return Left(UnexpectedFailure(e.toString()));
  }
}
```

In UI, ALWAYS handle all state cases:

```dart
// ❌ WRONG — missing error state
BlocBuilder<UserBloc, UserState>(
  builder: (context, state) {
    if (state is UserLoading) return const Loading();
    if (state is UserLoaded) return UserView(state.user);
    return const SizedBox.shrink(); // what about error?
  },
)

// ✅ CORRECT — all states handled
BlocBuilder<UserBloc, UserState>(
  builder: (context, state) {
    return switch (state) {
      UserInitial() => const SizedBox.shrink(),
      UserLoading() => const CircularProgressIndicator(),
      UserLoaded(:final user) => UserView(user),
      UserError(:final message) => ErrorView(message: message),
    };
  },
)
```

## Widget Lifecycle (CRITICAL)

ALWAYS check `mounted` after async operations:

```dart
// ❌ WRONG — crash if widget unmounted during async
Future<void> _load() async {
  final data = await repo.fetch();
  Navigator.of(context).push(...);  // CRASH if unmounted!
}

// ✅ CORRECT
Future<void> _load() async {
  final data = await repo.fetch();
  if (!context.mounted) return;     // Flutter 3.7+
  Navigator.of(context).push(...);
}
```

ALWAYS dispose controllers and subscriptions:

```dart
class _MyPageState extends State<MyPage> with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  late final TextEditingController _textController;
  StreamSubscription? _subscription;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(vsync: this);
    _textController = TextEditingController();
    _subscription = stream.listen(...);
  }

  @override
  void dispose() {
    _animController.dispose();
    _textController.dispose();
    _subscription?.cancel();
    super.dispose();
  }
}
```

## Code Quality Checklist

Before marking work complete:
- [ ] All state management uses immutable patterns
- [ ] No unsafe `!` on external data
- [ ] `const` used on all static widgets
- [ ] `mounted` checked after async in StatefulWidget
- [ ] All controllers disposed
- [ ] Error states handled in UI
- [ ] Files under 600 lines
- [ ] Functions under 50 lines
- [ ] No deep nesting (>4 levels)
- [ ] Meaningful names (no single letters except loop counters)
