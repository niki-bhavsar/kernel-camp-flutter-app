import 'package:flutter/material.dart';

class DashboardSubtitle extends StatelessWidget {
  final String title;
  final VoidCallback? onViewAllClick;

  const DashboardSubtitle({
    super.key,
    required this.title,
    this.onViewAllClick,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.shadow //appCustomBlackColor,
                ),
          ),
          Visibility(
            visible: onViewAllClick != null,
            child: TextButton(
              onPressed: () {
                onViewAllClick?.call();
              },
              child: Text(
                "View All",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
