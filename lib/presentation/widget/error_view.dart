import 'package:flutter/material.dart';
import 'package:flutter_base/core/constants/app_constants.dart';
import 'package:flutter_base/presentation/widget/app_button.dart';

class ErrorView extends StatelessWidget {
  final String? title;
  final String? message;
  final IconData? icon;
  final VoidCallback? onRetry;
  final String? retryButtonText;

  const ErrorView({
    super.key,
    this.title,
    this.message,
    this.icon,
    this.onRetry,
    this.retryButtonText,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.largeSpacing),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon ?? Icons.error_outline,
              size: 80,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: AppConstants.mediumSpacing),
            Text(
              title ?? 'Oops!',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.smallSpacing),
            Text(
              message ?? 'Something went wrong. Please try again.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: AppConstants.largeSpacing),
              AppButton(
                text: retryButtonText ?? 'Retry',
                onPressed: onRetry,
                icon: Icons.refresh,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class NetworkErrorView extends StatelessWidget {
  final VoidCallback? onRetry;

  const NetworkErrorView({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return ErrorView(
      title: 'No Internet Connection',
      message: 'Please check your internet connection and try again.',
      icon: Icons.wifi_off,
      onRetry: onRetry,
    );
  }
}

class ServerErrorView extends StatelessWidget {
  final VoidCallback? onRetry;

  const ServerErrorView({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return ErrorView(
      title: 'Server Error',
      message:
          'We are having some technical difficulties. Please try again later.',
      icon: Icons.cloud_off,
      onRetry: onRetry,
    );
  }
}

class NotFoundView extends StatelessWidget {
  final String? message;
  final VoidCallback? onGoBack;

  const NotFoundView({super.key, this.message, this.onGoBack});

  @override
  Widget build(BuildContext context) {
    return ErrorView(
      title: '404 - Not Found',
      message: message ?? 'The page you are looking for does not exist.',
      icon: Icons.search_off,
      onRetry: onGoBack,
      retryButtonText: 'Go Back',
    );
  }
}

class UnauthorizedView extends StatelessWidget {
  final VoidCallback? onLogin;

  const UnauthorizedView({super.key, this.onLogin});

  @override
  Widget build(BuildContext context) {
    return ErrorView(
      title: 'Unauthorized',
      message: 'You need to be logged in to access this page.',
      icon: Icons.lock_outline,
      onRetry: onLogin,
      retryButtonText: 'Login',
    );
  }
}
