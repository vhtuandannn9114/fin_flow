---
description: "Flutter testing: unit tests, widget tests, bloc tests, golden tests, integration tests"
alwaysApply: true
---
# Flutter Testing

## Test Pyramid

```
Integration Tests  (10%) — full user flows, real device
Widget Tests      (30%) — UI components, interactions
Unit Tests        (60%) — domain logic, use cases, utilities
```

Target coverage: **80% overall**, **90% for domain layer**.

## Unit Tests

### Use Case Testing

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockUserRepository extends Mock implements UserRepository {}

void main() {
  late MockUserRepository mockRepo;
  late GetUserById useCase;

  setUp(() {
    mockRepo = MockUserRepository();
    useCase = GetUserById(mockRepo);
  });

  group('GetUserById', () {
    const tUser = User(id: '1', name: 'Test', email: 'test@example.com');

    test('returns User on success', () async {
      // Arrange
      when(() => mockRepo.getUserById('1'))
          .thenAnswer((_) async => const Right(tUser));

      // Act
      final result = await useCase('1');

      // Assert
      expect(result, const Right(tUser));
      verify(() => mockRepo.getUserById('1')).called(1);
      verifyNoMoreInteractions(mockRepo);
    });

    test('returns ServerFailure on exception', () async {
      // Arrange
      when(() => mockRepo.getUserById(any()))
          .thenAnswer((_) async => const Left(ServerFailure('Not found')));

      // Act
      final result = await useCase('invalid');

      // Assert
      expect(result, const Left(ServerFailure('Not found')));
    });
  });
}
```

### Repository Testing

```dart
void main() {
  late MockUserRemoteDataSource mockRemote;
  late MockUserLocalDataSource mockLocal;
  late UserRepositoryImpl repository;

  setUp(() {
    mockRemote = MockUserRemoteDataSource();
    mockLocal = MockUserLocalDataSource();
    repository = UserRepositoryImpl(mockRemote, mockLocal);
  });

  group('getUserById', () {
    const tUserId = '1';
    const tUserDto = UserDto(id: '1', name: 'Test', email: 'test@example.com');
    const tUser = User(id: '1', name: 'Test', email: 'test@example.com');

    test('returns User when remote call succeeds', () async {
      // Arrange
      when(() => mockRemote.getUserById(tUserId))
          .thenAnswer((_) async => tUserDto);
      when(() => mockLocal.cacheUser(any()))
          .thenAnswer((_) async => {});

      // Act
      final result = await repository.getUserById(tUserId);

      // Assert
      expect(result, const Right(tUser));
      verify(() => mockRemote.getUserById(tUserId)).called(1);
      verify(() => mockLocal.cacheUser(tUserDto)).called(1);
    });

    test('returns ServerFailure on DioException', () async {
      // Arrange
      when(() => mockRemote.getUserById(any()))
          .thenThrow(DioException(
            requestOptions: RequestOptions(path: '/users/1'),
            message: 'Server error',
          ));

      // Act
      final result = await repository.getUserById(tUserId);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('Should return failure'),
      );
    });
  });
}
```

## Bloc / Cubit Tests

```dart
import 'package:bloc_test/bloc_test.dart';

void main() {
  late MockGetUserById mockGetUserById;

  setUp(() {
    mockGetUserById = MockGetUserById();
  });

  group('UserProfileCubit', () {
    const tUser = User(id: '1', name: 'Test', email: 'test@example.com');

    blocTest<UserProfileCubit, UserProfileState>(
      'emits [Loading, Loaded] when loadProfile succeeds',
      build: () {
        when(() => mockGetUserById('1'))
            .thenAnswer((_) async => const Right(tUser));
        return UserProfileCubit(mockGetUserById);
      },
      act: (cubit) => cubit.loadProfile('1'),
      expect: () => [
        UserProfileLoading(),
        const UserProfileLoaded(tUser),
      ],
      verify: (_) {
        verify(() => mockGetUserById('1')).called(1);
      },
    );

    blocTest<UserProfileCubit, UserProfileState>(
      'emits [Loading, Error] when loadProfile fails',
      build: () {
        when(() => mockGetUserById(any()))
            .thenAnswer((_) async => const Left(ServerFailure('Not found')));
        return UserProfileCubit(mockGetUserById);
      },
      act: (cubit) => cubit.loadProfile('invalid'),
      expect: () => [
        UserProfileLoading(),
        const UserProfileError('Not found'),
      ],
    );
  });
}
```

## Widget Tests

```dart
void main() {
  late MockAuthBloc mockAuthBloc;

  setUp(() {
    mockAuthBloc = MockAuthBloc();
  });

  testWidgets('LoginPage shows loading indicator when auth is loading', (tester) async {
    // Arrange
    when(() => mockAuthBloc.state).thenReturn(AuthLoading());

    // Act
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<AuthBloc>.value(
          value: mockAuthBloc,
          child: const LoginPage(),
        ),
      ),
    );

    // Assert
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('LoginPage shows error snackbar on failure', (tester) async {
    // Arrange
    whenListen(
      mockAuthBloc,
      Stream.fromIterable([
        AuthInitial(),
        AuthLoading(),
        const AuthFailure('Invalid credentials'),
      ]),
      initialState: AuthInitial(),
    );

    // Act
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<AuthBloc>.value(
          value: mockAuthBloc,
          child: const LoginPage(),
        ),
      ),
    );
    await tester.pump(); // Trigger stream event
    await tester.pump(); // Build with new state

    // Assert
    expect(find.text('Invalid credentials'), findsOneWidget);
  });

  testWidgets('LoginPage triggers login on button tap', (tester) async {
    // Arrange
    when(() => mockAuthBloc.state).thenReturn(AuthInitial());

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<AuthBloc>.value(
          value: mockAuthBloc,
          child: const LoginPage(),
        ),
      ),
    );

    // Act
    await tester.enterText(
      find.byKey(const Key('email_field')),
      'test@example.com',
    );
    await tester.enterText(
      find.byKey(const Key('password_field')),
      'password123',
    );
    await tester.tap(find.byKey(const Key('login_button')));
    await tester.pump();

    // Assert
    verify(() => mockAuthBloc.add(
      const LoginRequested('test@example.com', 'password123'),
    )).called(1);
  });
}
```

## Golden Tests

```dart
void main() {
  testWidgets('UserCard golden test', (tester) async {
    const tUser = User(
      id: '1',
      name: 'John Doe',
      email: 'john@example.com',
      avatarUrl: 'https://example.com/avatar.jpg',
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.light(),
        home: Scaffold(
          body: UserCard(user: tUser),
        ),
      ),
    );

    await expectLater(
      find.byType(UserCard),
      matchesGoldenFile('goldens/user_card_light.png'),
    );
  });

  testWidgets('UserCard dark theme golden test', (tester) async {
    const tUser = User(
      id: '1',
      name: 'John Doe',
      email: 'john@example.com',
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.dark(),
        home: Scaffold(
          body: UserCard(user: tUser),
        ),
      ),
    );

    await expectLater(
      find.byType(UserCard),
      matchesGoldenFile('goldens/user_card_dark.png'),
    );
  });
}

// Update goldens after intentional UI changes:
// flutter test --update-goldens
```

## Integration Tests

```dart
// integration_test/app_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:myapp/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('end-to-end test', () {
    testWidgets('login flow', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Wait for splash screen to finish
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Fill in login form
      await tester.enterText(
        find.byKey(const Key('email_field')),
        'test@example.com',
      );
      await tester.enterText(
        find.byKey(const Key('password_field')),
        'password123',
      );

      // Tap login button
      await tester.tap(find.byKey(const Key('login_button')));
      await tester.pumpAndSettle();

      // Verify navigation to home
      expect(find.byType(HomePage), findsOneWidget);
    });
  });
}

// Run integration tests:
// flutter test integration_test
```

## Test Coverage

```bash
# Generate coverage
flutter test --coverage

# View in browser
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html

# Check coverage percentage
lcov --summary coverage/lcov.info
```

## Testing Checklist

Before marking a feature complete:
- [ ] Unit tests for all use cases (100% coverage)
- [ ] Unit tests for repository implementations
- [ ] Bloc/Cubit tests for all events and state transitions
- [ ] Widget tests for key UI states (loading, success, error, empty)
- [ ] Golden tests for complex UI components
- [ ] Integration test for critical user flow
- [ ] Overall coverage ≥ 80%
- [ ] Domain layer coverage ≥ 90%
