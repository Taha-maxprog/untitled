import 'package:flutter/material.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_typography.dart';

class EmptyState extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const EmptyState({
    super.key,
    required this.title,
    required this.description,
    this.icon = Icons.inbox,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon,
              size: 64, color: AppColors.primaryPurple.withOpacity(0.85)),
          const SizedBox(height: 18),
          Text(title, style: AppTypography.headingLarge(isArabic: false)),
          const SizedBox(height: 10),
          Text(
            description,
            style: AppTypography.bodyMedium(
                isArabic: false, color: AppColors.textTertiary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
