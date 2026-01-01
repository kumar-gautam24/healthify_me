import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:healthify_me/core/theme/app_colors.dart';
import 'package:healthify_me/features/daily_log/presentation/cubit/daily_log_cubit.dart';
import 'package:healthify_me/features/daily_log/presentation/widgets/add_food_sheet.dart';
import 'package:healthify_me/features/daily_log/presentation/widgets/add_weight_sheet.dart';
import 'package:healthify_me/features/daily_log/presentation/widgets/add_measurement_sheet.dart';
import 'package:healthify_me/features/daily_log/presentation/widgets/add_daily_entry_sheet.dart';

class AddEntrySheet extends StatelessWidget {
  final DateTime selectedDate;

  const AddEntrySheet({super.key, required this.selectedDate});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.textHint,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Add Entry',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _buildOption(
                  context,
                  icon: Icons.restaurant,
                  label: 'Food',
                  color: AppColors.primary,
                  onTap: () => _openSheet(
                    context,
                    AddFoodSheet(selectedDate: selectedDate),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildOption(
                  context,
                  icon: Icons.monitor_weight,
                  label: 'Weight',
                  color: const Color(0xFF4CAF50),
                  onTap: () => _openSheet(
                    context,
                    AddWeightSheet(selectedDate: selectedDate),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildOption(
                  context,
                  icon: Icons.straighten,
                  label: 'Measurements',
                  color: const Color(0xFF9C27B0),
                  onTap: () => _openSheet(
                    context,
                    AddMeasurementSheet(selectedDate: selectedDate),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildOption(
                  context,
                  icon: Icons.insights,
                  label: 'Daily Stats',
                  color: const Color(0xFFFF9800),
                  onTap: () => _openSheet(
                    context,
                    AddDailyEntrySheet(selectedDate: selectedDate),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openSheet(BuildContext context, Widget sheet) {
    // Get the cubit before popping so we can pass it to the next sheet
    final cubit = context.read<DailyLogCubit>();
    Navigator.pop(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: sheet,
      ),
    );
  }
}
