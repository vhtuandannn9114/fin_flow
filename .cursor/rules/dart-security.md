---
description: "Flutter security: secrets management, HTTPS enforcement, input validation, platform security"
alwaysApply: true
---
# Flutter Security

## CRITICAL — Never Hardcode Secrets

❌ **NEVER** embed secrets in source code:

```dart
// ❌ WRONG — exposed in APK decompilation
const apiKey = 'sk_live_abc123...';
const databaseUrl = 'postgres://user:password@host/db';
```

✅ **CORRECT** — use environment variables:

```dart
// Pass at build time
// flutter build apk --dart-define=API_KEY=xxx
const apiKey = String.fromEnvironment('API_KEY');
const databaseUrl = String.fromEnvironment('DATABASE_URL');

// Or use envied package for obfuscation
@Envied(path: '.env', obfuscate: true)
abstract class Env {
  @EnviedField(varName: 'API_KEY')
  static final String apiKey = _Env.apiKey;
}
```

**Critical files to exclude from git:**
```gitignore
.env
.env.local
*.key
*.pem
android/key.properties
ios/Runner/GoogleService-Info.plist
```

## HTTPS Enforcement

❌ **NEVER** use cleartext HTTP in production:

```dart
// ❌ WRONG
Dio(BaseOptions(baseUrl: 'http://api.example.com'))
```

✅ **CORRECT**:

```dart
// Use HTTPS for all production traffic
Dio(BaseOptions(baseUrl: 'https://api.example.com'))

// For development, gate HTTP behind debug flag
final baseUrl = kDebugMode 
    ? 'http://localhost:3000'  // Local dev only
    : 'https://api.example.com';
```

**Android configuration:**

```xml
<!-- android/app/src/main/AndroidManifest.xml -->
<application
  android:usesCleartextTraffic="false">  <!-- Block HTTP in release -->
```

**iOS configuration:**

```xml
<!-- ios/Runner/Info.plist -->
<!-- Remove NSAllowsArbitraryLoads or set to false -->
<key>NSAppTransportSecurity</key>
<dict>
  <key>NSAllowsArbitraryLoads</key>
  <false/>
</dict>
```

## Input Validation

ALWAYS validate user input at system boundaries:

```dart
// ❌ WRONG — no validation
Future<void> createUser(String email, String password) async {
  await dio.post('/users', data: {'email': email, 'password': password});
}

// ✅ CORRECT — validate before processing
Future<Either<Failure, User>> createUser(String email, String password) async {
  // Validate email format
  if (!_isValidEmail(email)) {
    return const Left(ValidationFailure('Invalid email format'));
  }
  
  // Validate password strength
  if (password.length < 8) {
    return const Left(ValidationFailure('Password must be at least 8 characters'));
  }
  
  try {
    final response = await dio.post('/users', data: {
      'email': email,
      'password': password,
    });
    return Right(User.fromJson(response.data));
  } catch (e) {
    return Left(ServerFailure(e.toString()));
  }
}

bool _isValidEmail(String email) {
  return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
}
```

## Secure Storage

Use flutter_secure_storage for sensitive data:

```dart
@injectable
class SecureStorageService {
  const SecureStorageService(this._storage);
  final FlutterSecureStorage _storage;
  
  Future<void> saveToken(String token) async {
    await _storage.write(key: 'auth_token', value: token);
  }
  
  Future<String?> getToken() async {
    return _storage.read(key: 'auth_token');
  }
  
  Future<void> deleteToken() async {
    await _storage.delete(key: 'auth_token');
  }
}

// ❌ WRONG — SharedPreferences for tokens
SharedPreferences prefs = await SharedPreferences.getInstance();
prefs.setString('token', token);  // Unencrypted on disk!

// ✅ CORRECT — FlutterSecureStorage
await secureStorage.write(key: 'token', value: token);
```

## Authentication Headers

Always use secure token transmission:

```dart
@injectable
class AuthInterceptor extends Interceptor {
  const AuthInterceptor(this._secureStorage);
  final SecureStorageService _secureStorage;
  
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _secureStorage.getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}

// Register with Dio
final dio = Dio()..interceptors.add(getIt<AuthInterceptor>());
```

## Certificate Pinning (High Security)

For apps handling sensitive data:

```dart
// Using dio with certificate pinning
import 'package:dio_http_certificate_pinning/dio_http_certificate_pinning.dart';

final dio = Dio()
  ..interceptors.add(
    CertificatePinningInterceptor(
      allowedSHAFingerprints: [
        'AA:BB:CC:DD:EE:FF:00:11:22:33:44:55:66:77:88:99:AA:BB:CC:DD',
      ],
    ),
  );
```

## Platform-Specific Security

### Android ProGuard Rules

```proguard
# android/app/proguard-rules.pro
-keep class com.yourapp.** { *; }
-keepattributes *Annotation*
-keepattributes Signature
-keepattributes Exceptions
```

### iOS Keychain Access

```swift
// ios/Runner/AppDelegate.swift
import Flutter
import UIKit

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Enable keychain sharing if needed
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

## SQL Injection Prevention

Use parameterized queries with sqflite:

```dart
// ❌ WRONG — SQL injection risk
final results = await db.rawQuery(
  'SELECT * FROM users WHERE email = "${email}"'  // DANGEROUS!
);

// ✅ CORRECT — parameterized query
final results = await db.query(
  'users',
  where: 'email = ?',
  whereArgs: [email],
);
```

## Deep Link Security

Validate all deep link parameters:

```dart
// ❌ WRONG — trusts deep link data
GoRoute(
  path: '/product/:id',
  builder: (context, state) {
    final id = state.pathParameters['id']!;
    return ProductPage(id: id);  // What if id is malicious?
  },
)

// ✅ CORRECT — validate parameters
GoRoute(
  path: '/product/:id',
  builder: (context, state) {
    final id = state.pathParameters['id'];
    if (id == null || !_isValidProductId(id)) {
      return const ErrorPage(message: 'Invalid product ID');
    }
    return ProductPage(id: id);
  },
)

bool _isValidProductId(String id) {
  // Only allow alphanumeric and hyphens, reasonable length
  return RegExp(r'^[a-zA-Z0-9\-]{1,50}$').hasMatch(id);
}
```

## Security Checklist

Before releasing:
- [ ] No hardcoded API keys, tokens, or passwords
- [ ] HTTPS enforced for all production endpoints
- [ ] Cleartext traffic disabled in AndroidManifest.xml
- [ ] Sensitive data stored in flutter_secure_storage
- [ ] All user input validated
- [ ] SQL queries use parameters, not string interpolation
- [ ] Deep link parameters validated
- [ ] .env and credential files in .gitignore
- [ ] ProGuard enabled for Android release builds
- [ ] App Transport Security configured for iOS
- [ ] No debug logs or print statements in production
- [ ] Certificate pinning for high-security apps
