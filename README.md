# Flutter Base Project

A production-ready Flutter application template following **Clean Architecture** principles with **BLoC** state management, comprehensive error handling, and modern development practices.

## ✨ Features

### Architecture & State Management
- ✅ **Clean Architecture** with clear separation of concerns (Domain, Data, Presentation)
- ✅ **BLoC Pattern** for predictable state management
- ✅ **Dependency Injection** using GetIt
- ✅ **Repository Pattern** for data abstraction

### Core Features
- ✅ **Internationalization (i18n)** - Multi-language support with easy_localization
- ✅ **Theme Management** - Light & Dark themes with Material 3 support
- ✅ **Local Storage** - Persistent settings with SharedPreferences
- ✅ **Network Layer** - Dio HTTP client with interceptors
- ✅ **Error Handling** - Comprehensive failure handling with Either pattern
- ✅ **Logging System** - Configurable logger for debugging

### UI Components
- ✅ **Common Widget Library** - Reusable buttons, text fields, loading indicators
- ✅ **Error & Empty States** - Pre-built error and empty state widgets
- ✅ **Extensions & Utilities** - String, Context, DateTime extensions
- ✅ **Validators & Formatters** - Input validation and formatting utilities

### Network & API
- ✅ **API Client** - Configured Dio instance with interceptors
- ✅ **Authentication Interceptor** - Automatic token injection
- ✅ **Error Interceptor** - Automatic error handling and conversion
- ✅ **Network Info** - Connectivity checking
- ✅ **Base Response Models** - Standard API response handling

## 📁 Project Structure

```
lib/
├── core/
│   ├── config/           # App configuration (environments)
│   ├── constants/        # App constants and API endpoints
│   ├── di/              # Dependency injection setup
│   ├── error/           # Failures and exceptions
│   ├── extensions/      # Dart extensions (String, Context, DateTime)
│   ├── network/         # Network info and connectivity
│   ├── theme/           # App themes (light & dark)
│   ├── utils/           # Utilities (logger, validators, formatters)
│   └── strings.dart     # String constants
│
├── data/
│   ├── datasources/
│   │   ├── local/       # Local storage (SharedPreferences)
│   │   └── remote/      # API client and interceptors
│   ├── models/          # Data models (JSON serialization)
│   └── repositories/    # Repository implementations
│
├── domain/
│   ├── entities/        # Business entities
│   ├── repositories/    # Repository interfaces
│   └── usecases/        # Business use cases
│
├── presentation/
│   ├── screen/          # App screens with BLoC
│   │   ├── home/
│   │   ├── settings/
│   │   └── main/
│   └── widget/          # Reusable widgets
│
└── main.dart            # App entry point
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK: `^3.9.2`
- Dart SDK: `^3.9.2`

### Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd flutter_base
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

### Build for Production

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

## 🔧 Configuration

### Environment Setup

Configure different environments in `lib/core/config/app_config.dart`:

```dart
// Initialize environment in main.dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set environment
  AppConfig.initialize(Environment.development);
  // AppConfig.initialize(Environment.staging);
  // AppConfig.initialize(Environment.production);
  
  await setupServiceLocator();
  runApp(const MyApp());
}
```

### API Configuration

Update API base URLs in `lib/core/config/app_config.dart`:

```dart
factory AppConfig._development() {
  return AppConfig._(
    environment: Environment.development,
    apiBaseUrl: 'https://your-dev-api.com',
    enableLogging: true,
    enableCrashReporting: false,
  );
}
```

### Add New Language

1. Create translation file in `assets/translations/`:
```json
// assets/translations/es.json
{
  "app_name": "Base de Flutter",
  "home": "Inicio",
  "settings": "Configuración"
}
```

2. Update supported locales in `main.dart`:
```dart
EasyLocalization(
  supportedLocales: const [
    Locale('en'),
    Locale('tr'),
    Locale('es'), // Add new locale
  ],
  // ...
)
```

## 📦 Dependencies

### Core
- `flutter_bloc: ^8.1.6` - State management
- `equatable: ^2.0.5` - Value equality
- `get_it: ^8.0.2` - Dependency injection
- `dartz: ^0.10.1` - Functional programming (Either, Option)

### Network
- `dio: ^5.7.0` - HTTP client
- `connectivity_plus: ^6.1.0` - Network connectivity
- `pretty_dio_logger: ^1.4.0` - Network logging

### Storage & I18n
- `shared_preferences: ^2.3.4` - Local storage
- `easy_localization: ^3.0.8` - Internationalization

### Utilities
- `logger: ^2.5.0` - Logging
- `intl: ^0.20.1` - Date formatting

## 🏗️ Architecture

This project follows **Clean Architecture** principles:

### Layers

1. **Presentation Layer** (UI & BLoC)
   - Screens, Widgets, and State Management
   - No business logic, only UI logic

2. **Domain Layer** (Business Logic)
   - Entities, Repository Interfaces, Use Cases
   - Pure Dart, no framework dependencies

3. **Data Layer** (Implementation)
   - Models, Repository Implementations, Data Sources
   - Handles API calls and local storage

### Data Flow

```
User Interaction
    ↓
BLoC (Presentation)
    ↓
Use Case (Domain)
    ↓
Repository Interface (Domain)
    ↓
Repository Implementation (Data)
    ↓
Data Source (API/Local)
```

For detailed architecture guide, see [ARCHITECTURE.md](ARCHITECTURE.md)

## 🎯 Usage Examples

### Making API Calls

```dart
// 1. Define Entity (Domain)
class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  // ...
}

// 2. Define Repository Interface (Domain)
abstract class UserRepository {
  Future<Either<Failure, UserEntity>> getUser(String id);
}

// 3. Create Use Case (Domain)
class GetUserUseCase implements UseCase<UserEntity, String> {
  final UserRepository repository;
  GetUserUseCase(this.repository);
  
  @override
  Future<Either<Failure, UserEntity>> call(String userId) {
    return repository.getUser(userId);
  }
}

// 4. Implement Repository (Data)
class UserRepositoryImpl implements UserRepository {
  final ApiClient apiClient;
  
  @override
  Future<Either<Failure, UserEntity>> getUser(String id) async {
    try {
      final response = await apiClient.get('/users/$id');
      final user = UserModel.fromJson(response.data);
      return Right(user);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}

// 5. Use in BLoC (Presentation)
class UserBloc extends Bloc<UserEvent, UserState> {
  final GetUserUseCase getUser;
  
  UserBloc(this.getUser) : super(UserInitial()) {
    on<LoadUserEvent>((event, emit) async {
      emit(UserLoading());
      
      final result = await getUser(event.userId);
      
      result.fold(
        (failure) => emit(UserError(failure.message)),
        (user) => emit(UserLoaded(user)),
      );
    });
  }
}
```

### Error Handling

All operations return `Either<Failure, Success>`:

```dart
final result = await useCase(params);

result.fold(
  (failure) {
    // Handle error
    if (failure is NetworkFailure) {
      print('No internet connection');
    } else if (failure is ServerFailure) {
      print('Server error: ${failure.message}');
    }
  },
  (data) {
    // Handle success
    print('Success: $data');
  },
);
```

### Using Common Widgets

```dart
// Loading Indicator
LoadingIndicator()

// Error View
ErrorView(
  message: 'Something went wrong',
  onRetry: () => context.read<MyBloc>().add(RetryEvent()),
)

// Empty State
EmptyState(
  message: 'No items found',
  icon: Icons.inbox_outlined,
)

// App Button
AppButton(
  text: 'Submit',
  onPressed: () => print('Pressed'),
  isLoading: false,
)

// App Text Field
AppTextField(
  label: 'Email',
  hint: 'Enter your email',
  onChanged: (value) => print(value),
)
```

## 🧪 Testing

### Run Tests

```bash
# All tests
flutter test

# With coverage
flutter test --coverage
```

### Test Structure

```
test/
├── unit/
│   ├── domain/
│   ├── data/
│   └── core/
├── widget/
└── integration/
```

## 🎨 Theming

The app supports light and dark themes. Toggle between them in Settings.

### Customize Theme

Edit `lib/core/theme/app_theme.dart` and `lib/core/theme/app_colors.dart`:

```dart
// Light theme colors
static const Color primary = Color(0xFF6750A4);
static const Color secondary = Color(0xFF625B71);

// Dark theme colors
static const Color primaryDark = Color(0xFFD0BCFF);
static const Color secondaryDark = Color(0xFFCCC2DC);
```

## 📝 Adding a New Feature

1. **Create entity** in `lib/domain/entities/`
2. **Create repository interface** in `lib/domain/repositories/`
3. **Create use cases** in `lib/domain/usecases/`
4. **Create model** in `lib/data/models/`
5. **Implement repository** in `lib/data/repositories/`
6. **Register dependencies** in `lib/core/di/service_locator.dart`
7. **Create BLoC** in `lib/presentation/screen/[feature]/bloc/`
8. **Create screen** in `lib/presentation/screen/[feature]/`

See [ARCHITECTURE.md](ARCHITECTURE.md) for detailed examples.

## 🛠️ Development Tools

### Code Generation (if needed)

```bash
# Generate code (for json_serializable, etc.)
flutter pub run build_runner build --delete-conflicting-outputs
```

### Analyze Code

```bash
flutter analyze
```

### Format Code

```bash
flutter format lib/
```

## 📚 Resources

- [Clean Architecture Guide](ARCHITECTURE.md)
- [Next Steps & Roadmap](NEXT_STEPS.md)
- [Implementation Summary](IMPLEMENTATION_SUMMARY.md)

## 📄 License

This project is licensed under the MIT License.

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📧 Support

For support, email [your-email@example.com](mailto:your-email@example.com)

---

**Happy Coding! 🚀**
