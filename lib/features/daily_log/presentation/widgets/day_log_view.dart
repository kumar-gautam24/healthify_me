import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:healthify_me/core/constants/food_categories.dart';
import 'package:healthify_me/core/theme/app_colors.dart';
import 'package:healthify_me/features/daily_log/domain/entity/food_log_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/weight_log_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/measurement_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/daily_entry_entity.dart';
import 'package:healthify_me/features/daily_log/presentation/cubit/daily_log_cubit.dart';

class DayLogView extends StatelessWidget {
  final List<FoodLogEntity> foodLogs;
  final WeightLogEntity? weightLog;
  final MeasurementEntity? measurement;
  final DailyEntryEntity? dailyEntry;
  final DateTime selectedDate;

  const DayLogView({
    super.key,
    required this.foodLogs,
    this.weightLog,
    this.measurement,
    this.dailyEntry,
    required this.selectedDate,
  });

  bool get hasAnyData =>
      foodLogs.isNotEmpty ||
      weightLog != null ||
      measurement != null ||
      dailyEntry != null;

  @override
  Widget build(BuildContext context) {
    if (!hasAnyData) {
      return _buildEmptyState();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (dailyEntry != null) _buildDailyStats(context),
        if (weightLog != null) _buildWeightCard(),
        if (measurement != null && measurement!.hasAnyMeasurement)
          _buildMeasurementCard(),
        if (foodLogs.isNotEmpty) _buildFoodSection(context),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.event_note,
              size: 64,
              color: AppColors.textHint.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'No entries for this day',
              style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the button below to add your first entry',
              style: TextStyle(fontSize: 14, color: AppColors.textHint),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyStats(BuildContext context) {
    final entry = dailyEntry!;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.insights, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                'Daily Stats',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [
              if (entry.sleepHours != null)
                _buildStatChip('😴 ${entry.sleepHours}h sleep'),
              if (entry.waterGlasses != null)
                _buildStatChip('💧 ${entry.waterGlasses} glasses'),
              if (entry.sedentaryHours != null)
                _buildStatChip('🪑 ${entry.sedentaryHours}h sitting'),
              if (entry.steps != null)
                _buildStatChip('🚶 ${entry.steps} steps'),
              if (entry.mood != null)
                _buildStatChip(_getMoodEmoji(entry.mood!)),
            ],
          ),
          if (entry.symptoms?.isNotEmpty == true) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: entry.symptoms!.map((s) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    s.displayName,
                    style: TextStyle(fontSize: 12, color: AppColors.error),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 13, color: AppColors.textPrimary),
      ),
    );
  }

  String _getMoodEmoji(int mood) {
    const emojis = ['😢', '😔', '😐', '🙂', '😁'];
    return emojis[mood.clamp(1, 5) - 1];
  }

  Widget _buildWeightCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.monitor_weight, color: AppColors.primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Weight',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  '${weightLog!.weightKg?.toStringAsFixed(1) ?? "--"} kg',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMeasurementCard() {
    final m = measurement!;
    final measurements = <String, double?>{
      'Waist': m.waistCm,
      'Chest': m.chestCm,
      'Hips': m.hipsCm,
      'Arms': m.armsCm,
      'Thighs': m.thighsCm,
      'Neck': m.neckCm,
    };

    final entries = measurements.entries.where((e) => e.value != null).toList();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.straighten, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                'Body Measurements',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: entries.map((e) {
              return SizedBox(
                width: 80,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      e.key,
                      style: TextStyle(fontSize: 11, color: AppColors.textHint),
                    ),
                    Text(
                      '${e.value!.toStringAsFixed(1)} cm',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodSection(BuildContext context) {
    final grouped = <MealType, List<FoodLogEntity>>{};
    for (final log in foodLogs) {
      final mealType = log.mealType ?? MealType.snack;
      grouped.putIfAbsent(mealType, () => []).add(log);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Icon(Icons.restaurant, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                'Food Log',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        ...MealType.values
            .where((m) => grouped.containsKey(m))
            .map(
              (mealType) =>
                  _buildMealGroup(context, mealType, grouped[mealType]!),
            ),
      ],
    );
  }

  Widget _buildMealGroup(
    BuildContext context,
    MealType mealType,
    List<FoodLogEntity> logs,
  ) {
    final totalCal = logs.fold(0, (sum, l) => sum + (l.calories ?? 0));

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Text(
                  mealType.displayName,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
                const Spacer(),
                Text(
                  '$totalCal cal',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          ...logs.map((log) => _buildFoodItem(context, log)),
        ],
      ),
    );
  }

  Widget _buildFoodItem(BuildContext context, FoodLogEntity log) {
    return Dismissible(
      key: Key(log.id ?? ''),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        color: AppColors.error,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) {
        if (log.id != null) {
          context.read<DailyLogCubit>().deleteFoodLog(log.id!);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.background, width: 1),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    log.foodName ?? 'Food',
                    style: TextStyle(color: AppColors.textPrimary),
                  ),
                  if (log.categories?.isNotEmpty == true)
                    Wrap(
                      spacing: 4,
                      children: log.categories!.take(3).map((c) {
                        return Text(
                          c.emoji,
                          style: const TextStyle(fontSize: 12),
                        );
                      }).toList(),
                    ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${log.calories ?? 0} cal',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  'P:${log.proteinG?.toStringAsFixed(0) ?? 0}g',
                  style: TextStyle(fontSize: 11, color: AppColors.textHint),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
