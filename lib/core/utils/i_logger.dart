/// Logger interface for dependency injection
///
/// This abstraction allows components to depend on a logger contract
/// rather than a concrete implementation, making them fully testable
abstract class ILogger {
  void debug(dynamic message, [dynamic error, StackTrace? stackTrace]);
  void info(dynamic message, [dynamic error, StackTrace? stackTrace]);
  void warning(dynamic message, [dynamic error, StackTrace? stackTrace]);
  void error(dynamic message, [dynamic error, StackTrace? stackTrace]);
  void fatal(dynamic message, [dynamic error, StackTrace? stackTrace]);
}
