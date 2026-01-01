import 'package:flutter/material.dart';

import 'package:healthify_me/core/theme/app_colors.dart';

class TodaySummaryCard extends StatelessWidget {
  final int calories;
  final int calorieGoal;
  final int water;
  final int waterGoal;
  final int foodCount;

  const TodaySummaryCard({
    super.key,
    required this.calories,
    required this.calorieGoal,
    required this.water,
    required this.waterGoal,
    required this.foodCount,
  });

  @override
  Widget build(BuildContext context) {
    final calorieProgress = (calories / calorieGoal).clamp(0.0, 1.0);
    final waterProgress = (water / waterGoal).clamp(0.0, 1.0);
    final isOverCalories = calories > calorieGoal;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('📊', style: TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Text(
                "Today's Summary",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildProgressItem(
                  icon: '🔥',
                  label: 'Calories',
                  value: '$calories',
                  goal: '$calorieGoal',
                  progress: calorieProgress,
                  color: isOverCalories ? AppColors.error : AppColors.primary,
                  isOver: isOverCalories,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildProgressItem(
                  icon: '💧',
                  label: 'Water',
                  value: '$water',
                  goal: '$waterGoal',
                  progress: waterProgress,
                  color: const Color(0xFF2196F3),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text('🍽️', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Text(
                '$foodCount meals logged today',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressItem({
    required String icon,
    required String label,
    required String value,
    required String goal,
    required double progress,
    required Color color,
    bool isOver = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 16)),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isOver ? AppColors.error : AppColors.textPrimary,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 3, left: 4),
              child: Text(
                '/ $goal',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textHint,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: color.withValues(alpha: 0.2),
            valueColor: AlwaysStoppedAnimation(color),
            minHeight: 6,
          ),
        ),
      ],
    );
  }
}

