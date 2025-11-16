import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  /// Returns the current theme
  ThemeData get theme => Theme.of(this);

  /// Returns the current color scheme
  ColorScheme get colorScheme => theme.colorScheme;

  /// Returns the current text theme
  TextTheme get textTheme => theme.textTheme;

  /// Returns the media query data
  MediaQueryData get mediaQuery => MediaQuery.of(this);

  /// Returns the screen size
  Size get screenSize => mediaQuery.size;

  /// Returns the screen width
  double get screenWidth => screenSize.width;

  /// Returns the screen height
  double get screenHeight => screenSize.height;

  /// Checks if the device is in portrait mode
  bool get isPortrait => mediaQuery.orientation == Orientation.portrait;

  /// Checks if the device is in landscape mode
  bool get isLandscape => mediaQuery.orientation == Orientation.landscape;

  /// Returns the device pixel ratio
  double get devicePixelRatio => mediaQuery.devicePixelRatio;

  /// Returns the text scale factor
  double get textScaleFactor => mediaQuery.textScaler.scale(1.0);

  /// Returns the padding (safe area)
  EdgeInsets get padding => mediaQuery.padding;

  /// Returns the view insets (keyboard)
  EdgeInsets get viewInsets => mediaQuery.viewInsets;

  /// Checks if the keyboard is visible
  bool get isKeyboardVisible => viewInsets.bottom > 0;

  /// Shows a snackbar with the given message
  void showSnackBar(
    String message, {
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        action: action,
      ),
    );
  }

  /// Shows an error snackbar with the given message
  void showErrorSnackBar(
    String message, {
    Duration duration = const Duration(seconds: 4),
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        backgroundColor: colorScheme.error,
      ),
    );
  }

  /// Shows a success snackbar with the given message
  void showSuccessSnackBar(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        backgroundColor: Colors.green,
      ),
    );
  }

  /// Hides the keyboard
  void hideKeyboard() {
    FocusScope.of(this).unfocus();
  }

  /// Requests focus for the given node
  void requestFocus(FocusNode node) {
    FocusScope.of(this).requestFocus(node);
  }

  /// Navigates to the given route
  Future<T?> push<T>(Widget page) {
    return Navigator.of(this).push<T>(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  /// Replaces the current route with the given route
  Future<T?> pushReplacement<T extends Object?, TO extends Object?>(
    Widget page, {
    TO? result,
  }) {
    return Navigator.of(this).pushReplacement<T, TO>(
      MaterialPageRoute(builder: (_) => page),
      result: result,
    );
  }

  /// Pops the current route
  void pop<T>([T? result]) {
    Navigator.of(this).pop(result);
  }

  /// Pops until the first route
  void popUntilFirst() {
    Navigator.of(this).popUntil((route) => route.isFirst);
  }

  /// Checks if the route can be popped
  bool get canPop => Navigator.of(this).canPop();
}

