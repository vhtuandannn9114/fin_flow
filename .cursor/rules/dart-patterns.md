---
description: "Flutter architectural patterns: state management (Bloc, Riverpod), clean architecture, navigation, dependency injection"
alwaysApply: true
---
# Flutter Patterns

## State Management

### Bloc Pattern (flutter_bloc ^8)

```dart
// Cubit — for simple state without complex events
@injectable
class CounterCubit extends Cubit<int> {
  CounterCubit() : super(0);
  
  void increment() => emit(state + 1);
  void decrement() => emit(state - 1);
}

// Bloc — for complex event-driven state
@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._loginUseCase, this._logoutUseCase) : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
  }
  
  final LoginUseCase _loginUseCase;
  final LogoutUseCase _logoutUseCase;
  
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

// Usage in widget
BlocProvider(
  create: (context) => getIt<AuthBloc>(),
  child: BlocBuilder<AuthBloc, AuthState>(
    builder: (context, state) {
      return switch (state) {
        AuthInitial() => const LoginForm(),
        AuthLoading() => const LoadingIndicator(),
        AuthSuccess(:final user) => HomePage(user: user),
        AuthFailure(:final message) => ErrorView(message: message),
      };
    },
  ),
)
```

### Riverpod Pattern (riverpod ^2)

```dart
// Simple async provider
@riverpod
Future<List<Product>> products(ProductsRef ref) async {
  return ref.watch(productRepoProvider).getAll();
}

// Notifier — for stateful logic
@riverpod
class CartNotifier extends _$CartNotifier {
  @override
  List<CartItem> build() => [];

  void addItem(Product product) {
    state = [...state, CartItem(product: product, quantity: 1)];
  }

  void removeItem(String productId) {
    state = state.where((item) => item.product.id != productId).toList();
  }

  void updateQuantity(String productId, int quantity) {
    state = [
      for (final item in state)
        if (item.product.id == productId)
          item.copyWith(quantity: quantity)
        else
          item,
    ];
  }
}

// Usage
class CartPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartNotifierProvider);
    
    return ListView.builder(
      itemCount: cart.length,
      itemBuilder: (context, index) {
        final item = cart[index];
        return CartItemTile(
          item: item,
          onRemove: () => ref.read(cartNotifierProvider.notifier)
              .removeItem(item.product.id),
        );
      },
    );
  }
}
```

## Clean Architecture

### Domain Layer (Pure Dart)

```dart
// Entity — immutable with freezed
@freezed
class User with _$User {
  const factory User({
    required String id,
    required String name,
    required String email,
    @Default('') String avatarUrl,
  }) = _User;
}

// Repository interface — no implementation details
abstract class UserRepository {
  Future<Either<Failure, User>> getUserById(String id);
  Future<Either<Failure, List<User>>> searchUsers(String query);
  Future<Either<Failure, User>> updateUser(User user);
}

// Use case — single responsibility
@injectable
class GetUserById {
  const GetUserById(this._repository);
  final UserRepository _repository;
  
  Future<Either<Failure, User>> call(String id) => _repository.getUserById(id);
}
```

### Data Layer

```dart
// DTO — JSON serialization
@JsonSerializable()
class UserDto {
  const UserDto({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
  });
  
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;

  factory UserDto.fromJson(Map<String, dynamic> json) => _$UserDtoFromJson(json);
  Map<String, dynamic> toJson() => _$UserDtoToJson(this);
  
  // Mapper to domain entity
  User toDomain() => User(
    id: id,
    name: name,
    email: email,
    avatarUrl: avatarUrl ?? '',
  );
}

// Data source — API calls
@injectable
class UserRemoteDataSource {
  const UserRemoteDataSource(this._dio);
  final Dio _dio;
  
  Future<UserDto> getUserById(String id) async {
    final response = await _dio.get('/users/$id');
    return UserDto.fromJson(response.data);
  }
}

// Repository implementation
@LazySingleton(as: UserRepository)
class UserRepositoryImpl implements UserRepository {
  const UserRepositoryImpl(this._remote, this._local);
  final UserRemoteDataSource _remote;
  final UserLocalDataSource _local;
  
  @override
  Future<Either<Failure, User>> getUserById(String id) async {
    try {
      final dto = await _remote.getUserById(id);
      await _local.cacheUser(dto);
      return Right(dto.toDomain());
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout) {
        return const Left(NetworkFailure('Connection timeout'));
      }
      return Left(ServerFailure(e.message ?? 'Server error'));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }
}
```

## Navigation (go_router)

```dart
@riverpod
GoRouter router(RouterRef ref) {
  final authState = ref.watch(authStateProvider);
  
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final isAuthRoute = state.matchedLocation.startsWith('/auth');
      
      if (!isLoggedIn && !isAuthRoute) return '/auth/login';
      if (isLoggedIn && isAuthRoute) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/auth/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/users/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return UserDetailPage(userId: id);
        },
      ),
    ],
  );
}
```

## Dependency Injection (get_it + injectable)

```dart
// Setup
@InjectableInit()
void configureDependencies() => getIt.init();

void main() {
  configureDependencies();
  runApp(MyApp());
}

// Register services
@injectable
class AuthService {
  const AuthService(this._dio, this._storage);
  final Dio _dio;
  final SecureStorage _storage;
}

@lazySingleton
class DatabaseService {
  // Created once on first use
}

@singleton
class AppConfig {
  // Created at startup
}

// Module for third-party deps
@module
abstract class AppModule {
  @lazySingleton
  Dio get dio => Dio(BaseOptions(
    baseUrl: Env.apiUrl,
    connectTimeout: const Duration(seconds: 30),
  ));
  
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();
}
```

## Error Handling (dartz Either)

```dart
// Failure hierarchy
abstract class Failure {
  const Failure(this.message);
  final String message;
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

// Usage in repository
Future<Either<Failure, T>> _handleApiCall<T>(
  Future<T> Function() call,
) async {
  try {
    final result = await call();
    return Right(result);
  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionTimeout) {
      return const Left(NetworkFailure('Connection timeout'));
    }
    return Left(ServerFailure(e.message ?? 'Server error'));
  } catch (e) {
    return Left(UnexpectedFailure(e.toString()));
  }
}

// Usage in UI
result.fold(
  (failure) => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(failure.message)),
  ),
  (user) => context.go('/profile/${user.id}'),
);
```

## Pattern Selection Guide

| Scenario | Pattern |
|----------|---------|
| Simple counter, toggle | Cubit |
| Complex events (login, form submission) | Bloc |
| Async data fetching | Riverpod provider |
| Complex client-side state | Riverpod notifier |
| API calls | Repository pattern + Either |
| Navigation with auth | go_router + redirect |
| DI for services | get_it + injectable |
