import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:intl/intl.dart';

import 'package:healthify_me/core/theme/app_colors.dart';
import 'package:healthify_me/features/daily_log/domain/entity/weight_log_entity.dart';

class WeightChart extends StatelessWidget {
  final List<WeightLogEntity> weightLogs;

  const WeightChart({super.key, required this.weightLogs});

  @override
  Widget build(BuildContext context) {
    if (weightLogs.isEmpty) {
      return _buildEmptyState();
    }

    // Sort by date ascending for chart
    final sortedLogs = List<WeightLogEntity>.from(weightLogs)
      ..sort((a, b) => (a.date ?? DateTime.now()).compareTo(b.date ?? DateTime.now()));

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
              Icon(Icons.show_chart, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                'Weight Trend',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              Text(
                'Last ${weightLogs.length} entries',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textHint,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: SfCartesianChart(
              plotAreaBorderWidth: 0,
              margin: EdgeInsets.zero,
              primaryXAxis: DateTimeAxis(
                majorGridLines: const MajorGridLines(width: 0),
                axisLine: const AxisLine(width: 0),
                labelStyle: TextStyle(
                  color: AppColors.textHint,
                  fontSize: 10,
                ),
                dateFormat: DateFormat.MMMd(),
              ),
              primaryYAxis: NumericAxis(
                majorGridLines: MajorGridLines(
                  width: 1,
                  color: AppColors.textHint.withValues(alpha: 0.2),
                ),
                axisLine: const AxisLine(width: 0),
                labelStyle: TextStyle(
                  color: AppColors.textHint,
                  fontSize: 10,
                ),
                numberFormat: NumberFormat('#0.0'),
              ),
              tooltipBehavior: TooltipBehavior(
                enable: true,
                color: AppColors.surface,
                textStyle: TextStyle(color: AppColors.textPrimary),
              ),
              series: <CartesianSeries<WeightLogEntity, DateTime>>[
                SplineAreaSeries<WeightLogEntity, DateTime>(
                  dataSource: sortedLogs,
                  xValueMapper: (log, _) => log.date ?? DateTime.now(),
                  yValueMapper: (log, _) => log.weightKg ?? 0,
                  color: AppColors.primary.withValues(alpha: 0.2),
                  borderColor: AppColors.primary,
                  borderWidth: 3,
                  splineType: SplineType.monotonic,
                  markerSettings: MarkerSettings(
                    isVisible: true,
                    width: 8,
                    height: 8,
                    color: AppColors.primary,
                    borderColor: Colors.white,
                    borderWidth: 2,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _buildTrendInfo(sortedLogs),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.show_chart, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                'Weight Trend',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Icon(
            Icons.timeline,
            size: 48,
            color: AppColors.textHint.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 12),
          Text(
            'No weight data yet',
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 4),
          Text(
            'Start logging your weight to see trends',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textHint,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendInfo(List<WeightLogEntity> sortedLogs) {
    if (sortedLogs.length < 2) return const SizedBox.shrink();

    final first = sortedLogs.first.weightKg ?? 0;
    final last = sortedLogs.last.weightKg ?? 0;
    final change = last - first;
    final isLoss = change < 0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          isLoss ? Icons.trending_down : Icons.trending_up,
          color: isLoss ? AppColors.success : AppColors.error,
          size: 16,
        ),
        const SizedBox(width: 4),
        Text(
          '${isLoss ? "" : "+"}${change.toStringAsFixed(1)} kg',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isLoss ? AppColors.success : AppColors.error,
          ),
        ),
        Text(
          ' over this period',
          style: TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
