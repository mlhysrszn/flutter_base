import 'package:logger/logger.dart';
import 'package:flutter_base/core/config/app_config.dart';
import 'package:flutter_base/core/utils/i_logger.dart';

/// Implementation of ILogger using the logger package
///
/// This class can be injected as a dependency for full testability
class AppLogger implements ILogger {
  final Logger _logger;

  AppLogger({
    bool enableLogging = true,
    int methodCount = 2,
    int errorMethodCount = 8,
    int lineLength = 120,
  }) : _logger = Logger(
         printer: PrettyPrinter(
           methodCount: methodCount,
           errorMethodCount: errorMethodCount,
           lineLength: lineLength,
           colors: true,
           printEmojis: true,
         ),
         level: enableLogging ? Level.debug : Level.off,
       );

  /// Factory constructor for creating logger from AppConfig
  factory AppLogger.fromConfig() {
    return AppLogger(enableLogging: AppConfig.instance.enableLogging);
  }

  @override
  void debug(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.d(message, error: error, stackTrace: stackTrace);
  }

  @override
  void info(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.i(message, error: error, stackTrace: stackTrace);
  }

  @override
  void warning(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.w(message, error: error, stackTrace: stackTrace);
  }

  @override
  void error(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  @override
  void fatal(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.f(message, error: error, stackTrace: stackTrace);
  }
}

/// Static convenience wrapper for backward compatibility
///
/// Note: Using this directly makes code less testable.
/// Prefer injecting ILogger for new code.
class AppLoggerStatic {
  AppLoggerStatic._();

  static ILogger? _instance;

  static ILogger get instance {
    _instance ??= AppLogger.fromConfig();
    return _instance!;
  }

  // Convenience methods for backward compatibility
  static void debug(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    instance.debug(message, error, stackTrace);
  }

  static void info(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    instance.info(message, error, stackTrace);
  }

  static void warning(
    dynamic message, [
    dynamic error,
    StackTrace? stackTrace,
  ]) {
    instance.warning(message, error, stackTrace);
  }

  static void error(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    instance.error(message, error, stackTrace);
  }

  static void fatal(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    instance.fatal(message, error, stackTrace);
  }
}
