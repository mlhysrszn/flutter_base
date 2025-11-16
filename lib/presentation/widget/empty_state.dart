import 'package:flutter/material.dart';
import 'package:flutter_base/core/constants/app_constants.dart';
import 'package:flutter_base/presentation/widget/app_button.dart';

class EmptyState extends StatelessWidget {
  final String? title;
  final String? message;
  final IconData? icon;
  final VoidCallback? onAction;
  final String? actionButtonText;
  final Widget? customAction;

  const EmptyState({
    super.key,
    this.title,
    this.message,
    this.icon,
    this.onAction,
    this.actionButtonText,
    this.customAction,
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
              icon ?? Icons.inbox_outlined,
              size: 80,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.3),
            ),
            const SizedBox(height: AppConstants.mediumSpacing),
            Text(
              title ?? 'Nothing Here',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            if (message != null) ...[
              const SizedBox(height: AppConstants.smallSpacing),
              Text(
                message!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.6),
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (customAction != null) ...[
              const SizedBox(height: AppConstants.largeSpacing),
              customAction!,
            ] else if (onAction != null) ...[
              const SizedBox(height: AppConstants.largeSpacing),
              AppButton(
                text: actionButtonText ?? 'Get Started',
                onPressed: onAction,
                icon: Icons.add,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class NoDataView extends StatelessWidget {
  final VoidCallback? onRefresh;

  const NoDataView({super.key, this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      title: 'No Data Available',
      message: 'There is no data to display at the moment.',
      icon: Icons.data_usage_outlined,
      onAction: onRefresh,
      actionButtonText: 'Refresh',
    );
  }
}

class NoResultsView extends StatelessWidget {
  final String? searchQuery;

  const NoResultsView({super.key, this.searchQuery});

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      title: 'No Results Found',
      message: searchQuery != null
          ? 'No results found for "$searchQuery".\nTry adjusting your search.'
          : 'No results found. Try adjusting your search.',
      icon: Icons.search_off,
    );
  }
}

class NoItemsView extends StatelessWidget {
  final String itemName;
  final VoidCallback? onAdd;

  const NoItemsView({super.key, required this.itemName, this.onAdd});

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      title: 'No $itemName',
      message: 'You don\'t have any $itemName yet.',
      icon: Icons.inventory_2_outlined,
      onAction: onAdd,
      actionButtonText: 'Add $itemName',
    );
  }
}
