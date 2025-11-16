enum Environment { development, staging, production }

class AppConfig {
  final Environment environment;
  final String apiBaseUrl;
  final bool enableLogging;
  final bool enableCrashReporting;

  AppConfig._({
    required this.environment,
    required this.apiBaseUrl,
    required this.enableLogging,
    required this.enableCrashReporting,
  });

  static AppConfig? _instance;

  static AppConfig get instance {
    _instance ??= AppConfig._development();
    return _instance!;
  }

  static void initialize(Environment environment) {
    switch (environment) {
      case Environment.development:
        _instance = AppConfig._development();
        break;
      case Environment.staging:
        _instance = AppConfig._staging();
        break;
      case Environment.production:
        _instance = AppConfig._production();
        break;
    }
  }

  // Development configuration
  factory AppConfig._development() {
    return AppConfig._(
      environment: Environment.development,
      apiBaseUrl: 'https://dev-api.example.com',
      enableLogging: true,
      enableCrashReporting: false,
    );
  }

  // Staging configuration
  factory AppConfig._staging() {
    return AppConfig._(
      environment: Environment.staging,
      apiBaseUrl: 'https://staging-api.example.com',
      enableLogging: true,
      enableCrashReporting: true,
    );
  }

  // Production configuration
  factory AppConfig._production() {
    return AppConfig._(
      environment: Environment.production,
      apiBaseUrl: 'https://api.example.com',
      enableLogging: false,
      enableCrashReporting: true,
    );
  }

  bool get isDevelopment => environment == Environment.development;
  bool get isStaging => environment == Environment.staging;
  bool get isProduction => environment == Environment.production;
}
