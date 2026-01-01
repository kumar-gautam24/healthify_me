import 'package:flutter/material.dart';

import 'package:healthify_me/core/theme/app_colors.dart';

class AlertsCard extends StatelessWidget {
  final int todayCalories;
  final int calorieGoal;
  final double? weightChange;
  final int todayFoodCount;

  const AlertsCard({
    super.key,
    required this.todayCalories,
    required this.calorieGoal,
    this.weightChange,
    required this.todayFoodCount,
  });

  @override
  Widget build(BuildContext context) {
    final alerts = <_Alert>[];

    // Check for various conditions
    if (todayFoodCount == 0) {
      alerts.add(_Alert(
        icon: Icons.restaurant,
        message: "You haven't logged any food today",
        type: AlertType.warning,
      ));
    }

    if (todayCalories > calorieGoal) {
      final over = todayCalories - calorieGoal;
      alerts.add(_Alert(
        icon: Icons.warning,
        message: 'You\'re $over cal over your daily goal',
        type: AlertType.error,
      ));
    } else if (todayCalories > 0 && todayCalories < calorieGoal * 0.5) {
      alerts.add(_Alert(
        icon: Icons.info_outline,
        message: 'Remember to eat enough - you\'re below 50% of your goal',
        type: AlertType.info,
      ));
    }

    if (weightChange != null && weightChange! > 1) {
      alerts.add(_Alert(
        icon: Icons.trending_up,
        message: 'Weight increased by ${weightChange!.toStringAsFixed(1)} kg this month',
        type: AlertType.warning,
      ));
    } else if (weightChange != null && weightChange! < -2) {
      alerts.add(_Alert(
        icon: Icons.trending_down,
        message: 'Great progress! Lost ${weightChange!.abs().toStringAsFixed(1)} kg',
        type: AlertType.success,
      ));
    }

    if (alerts.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Text('🔔', style: TextStyle(fontSize: 20)),
                const SizedBox(width: 8),
                Text(
                  'Alerts',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          ...alerts.map((alert) => _buildAlertItem(alert)),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildAlertItem(_Alert alert) {
    final color = switch (alert.type) {
      AlertType.error => AppColors.error,
      AlertType.warning => const Color(0xFFFF9800),
      AlertType.success => AppColors.success,
      AlertType.info => AppColors.primary,
    };

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(alert.icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              alert.message,
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Alert {
  final IconData icon;
  final String message;
  final AlertType type;

  _Alert({
    required this.icon,
    required this.message,
    required this.type,
  });
}

enum AlertType { error, warning, success, info }

