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
│   ├── config/
│   │   └── app_config.dart              # App configuration (environments)
│   ├── constants/
│   │   ├── api_endpoints.dart           # API endpoint constants
│   │   └── app_constants.dart           # App-wide constants
│   ├── di/
│   │   └── service_locator.dart         # Dependency injection setup
│   ├── error/
│   │   ├── exceptions.dart              # Custom exceptions
│   │   └── failures.dart                # Failure classes
│   ├── extensions/
│   │   ├── context_extensions.dart      # BuildContext extensions
│   │   ├── date_time_extensions.dart    # DateTime extensions
│   │   └── string_extensions.dart       # String extensions
│   ├── network/
│   │   └── network_info.dart            # Network connectivity checking
│   ├── theme/
│   │   ├── app_colors.dart              # Color definitions
│   │   └── app_theme.dart               # Theme configurations
│   ├── utils/
│   │   ├── formatters.dart              # Input formatters
│   │   ├── i_logger.dart                # Logger interface
│   │   ├── logger.dart                  # Logger implementation
│   │   └── validators.dart              # Input validators
│   └── strings.dart                     # String constants
│
├── data/
│   ├── datasources/
│   │   ├── local/
│   │   │   └── local_data_source_impl.dart  # SharedPreferences implementation
│   │   └── remote/
│   │       ├── api_client.dart              # Dio API client
│   │       ├── user_remote_data_source.dart # User API implementation
│   │       └── interceptors/
│   │           ├── auth_interceptor.dart    # JWT token interceptor
│   │           └── error_interceptor.dart   # Error handling interceptor
│   ├── models/
│   │   ├── api_response.dart            # Generic API response model
│   │   └── user_dto.dart                # User data transfer object
│   └── repositories/
│       └── user_repository_impl.dart    # User repository implementation
│
├── domain/
│   ├── datasources/
│   │   ├── local_data_source.dart       # Local storage interface
│   │   └── user_remote_data_source.dart # User API interface
│   ├── entities/
│   │   └── user_entity.dart             # User business entity
│   ├── repositories/
│   │   └── user_repository.dart         # User repository interface
│   └── usecases/
│       ├── base_usecase.dart            # Base use case interface
│       ├── get_current_user_usecase.dart # Get current user
│       ├── get_users_usecase.dart       # Get list of users
│       ├── search_users_usecase.dart    # Search users
│       └── update_user_usecase.dart     # Update user
│
├── presentation/
│   ├── screen/
│   │   ├── home/
│   │   │   ├── bloc/
│   │   │   │   ├── home_bloc.dart       # Home BLoC
│   │   │   │   ├── home_event.dart      # Home events
│   │   │   │   └── home_state.dart      # Home states
│   │   │   ├── widget/                  # Home-specific widgets
│   │   │   └── home_screen.dart         # Home screen
│   │   ├── settings/
│   │   │   ├── bloc/
│   │   │   │   ├── settings_bloc.dart   # Settings BLoC
│   │   │   │   ├── settings_event.dart  # Settings events
│   │   │   │   └── settings_state.dart  # Settings states
│   │   │   ├── widget/
│   │   │   │   ├── language_dialog.dart # Language picker dialog
│   │   │   │   └── language_option_widget.dart
│   │   │   └── settings_screen.dart     # Settings screen
│   │   └── main/
│   │       └── main_screen.dart         # Main navigation screen
│   └── widget/                          # Reusable widgets
│       ├── app_button.dart              # Custom button widget
│       ├── app_text_field.dart          # Custom text field widget
│       ├── empty_state.dart             # Empty state widget
│       ├── error_view.dart              # Error display widget
│       ├── loading_indicator.dart       # Loading indicator widget
│       └── text_widget.dart             # Custom text widget
│
└── main.dart                            # App entry point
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

### Dev Dependencies
- `flutter_test` - Flutter testing framework
- `flutter_lints: ^6.0.0` - Lint rules
- `mockito: ^5.4.4` - Mocking framework for tests
- `build_runner: ^2.4.13` - Code generation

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

### Implemented Features

The project comes with a complete User management example implementation:

**Domain Layer:**
- `UserEntity` - Business entity for users
- `UserRepository` - Repository interface
- `UserRemoteDataSource` - Data source interface
- **Use Cases:**
  - `GetUsersUseCase` - Fetch list of users
  - `GetCurrentUserUseCase` - Get current user details
  - `SearchUsersUseCase` - Search users by query
  - `UpdateUserUseCase` - Update user information

**Data Layer:**
- `UserDto` - Data transfer object with JSON serialization
- `UserRemoteDataSourceImpl` - API implementation
- `UserRepositoryImpl` - Repository implementation with error handling
- `ApiClient` - Configured Dio client
- **Interceptors:**
  - `AuthInterceptor` - JWT token injection
  - `ErrorInterceptor` - Error handling and conversion

**Presentation Layer:**
- `HomeScreen` - Main screen with user list
- `SettingsScreen` - App settings with theme & language
- `MainScreen` - Bottom navigation container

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
├── data/
│   ├── datasources/
│   │   └── remote/
│   │       ├── user_remote_data_source_test.dart
│   │       └── user_remote_data_source_test.mocks.dart
│   ├── models/
│   │   └── user_dto_test.dart
│   └── repositories/
│       ├── user_repository_impl_test.dart
│       └── user_repository_impl_test.mocks.dart
├── domain/
│   ├── entities/
│   │   └── user_entity_test.dart
│   └── usecases/
│       ├── get_current_user_usecase_test.dart
│       ├── get_current_user_usecase_test.mocks.dart
│       ├── get_users_usecase_test.dart
│       ├── get_users_usecase_test.mocks.dart
│       ├── search_users_usecase_test.dart
│       ├── search_users_usecase_test.mocks.dart
│       ├── update_user_usecase_test.dart
│       └── update_user_usecase_test.mocks.dart
└── fixtures/
    └── user_fixtures.dart      # Test data fixtures
```

### Test Coverage

The project includes comprehensive unit tests for:
- ✅ **Domain Layer**: Entities and Use Cases
- ✅ **Data Layer**: Models, Data Sources, and Repositories
- ✅ **Mocking**: Using Mockito for dependency mocking
- ✅ **Fixtures**: Reusable test data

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

Follow this step-by-step guide to add a new feature:

### 1. Domain Layer (Business Logic)

1. **Create entity** in `lib/domain/entities/`
   ```dart
   // lib/domain/entities/product_entity.dart
   class ProductEntity extends Equatable {
     final String id;
     final String name;
     final double price;
     // ...
   }
   ```

2. **Create data source interface** in `lib/domain/datasources/`
   ```dart
   // lib/domain/datasources/product_remote_data_source.dart
   abstract class ProductRemoteDataSource {
     Future<List<ProductEntity>> getProducts();
   }
   ```

3. **Create repository interface** in `lib/domain/repositories/`
   ```dart
   // lib/domain/repositories/product_repository.dart
   abstract class ProductRepository {
     Future<Either<Failure, List<ProductEntity>>> getProducts();
   }
   ```

4. **Create use cases** in `lib/domain/usecases/`
   ```dart
   // lib/domain/usecases/get_products_usecase.dart
   class GetProductsUseCase implements UseCase<List<ProductEntity>, NoParams> {
     final ProductRepository repository;
     // ...
   }
   ```

### 2. Data Layer (Implementation)

5. **Create model (DTO)** in `lib/data/models/`
   ```dart
   // lib/data/models/product_dto.dart
   class ProductDto extends ProductEntity {
     // Add fromJson, toJson methods
   }
   ```

6. **Implement remote data source** in `lib/data/datasources/remote/`
   ```dart
   // lib/data/datasources/remote/product_remote_data_source.dart
   class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
     final ApiClient apiClient;
     // Implementation using Dio
   }
   ```

7. **Implement repository** in `lib/data/repositories/`
   ```dart
   // lib/data/repositories/product_repository_impl.dart
   class ProductRepositoryImpl implements ProductRepository {
     final ProductRemoteDataSource remoteDataSource;
     // Implementation with error handling
   }
   ```

### 3. Presentation Layer (UI & State)

8. **Create BLoC** in `lib/presentation/screen/[feature]/bloc/`
   ```dart
   // lib/presentation/screen/products/bloc/
   // - product_bloc.dart
   // - product_event.dart
   // - product_state.dart
   ```

9. **Create screen** in `lib/presentation/screen/[feature]/`
   ```dart
   // lib/presentation/screen/products/products_screen.dart
   ```

10. **Create feature widgets** in `lib/presentation/screen/[feature]/widget/`

### 4. Setup Dependencies

11. **Register dependencies** in `lib/core/di/service_locator.dart`
    ```dart
    // Data sources
    sl.registerLazySingleton<ProductRemoteDataSource>(
      () => ProductRemoteDataSourceImpl(sl()),
    );
    
    // Repositories
    sl.registerLazySingleton<ProductRepository>(
      () => ProductRepositoryImpl(sl()),
    );
    
    // Use cases
    sl.registerLazySingleton(() => GetProductsUseCase(sl()));
    
    // BLoC
    sl.registerFactory(() => ProductBloc(sl()));
    ```

### 5. Testing

12. **Write tests** following the structure in `test/`:
    - Entity tests in `test/domain/entities/`
    - Use case tests in `test/domain/usecases/`
    - Model tests in `test/data/models/`
    - Data source tests in `test/data/datasources/`
    - Repository tests in `test/data/repositories/`

See [ARCHITECTURE.md](ARCHITECTURE.md) for detailed examples.

## 🛠️ Development Tools

### Code Generation

Generate mock classes for testing using Mockito:

```bash
# Generate mocks for tests
flutter pub run build_runner build --delete-conflicting-outputs

# Watch mode (auto-regenerate on file changes)
flutter pub run build_runner watch --delete-conflicting-outputs
```

### Analyze Code

```bash
flutter analyze
```

### Format Code

```bash
# Format all Dart files
flutter format .

# Format specific directory
flutter format lib/
```

### Clean Build

```bash
# Clean build artifacts
flutter clean

# Get dependencies
flutter pub get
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
