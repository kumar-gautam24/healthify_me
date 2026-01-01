import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:healthify_me/core/theme/app_colors.dart';
import 'package:healthify_me/core/utils/bmi_calculator.dart';

class BMICard extends StatelessWidget {
  final double? currentWeight;
  final double? heightCm;
  final double? goalWeight;

  const BMICard({
    super.key,
    this.currentWeight,
    this.heightCm,
    this.goalWeight,
  });

  @override
  Widget build(BuildContext context) {
    final bmi = HealthCalculator.calculateBMI(currentWeight, heightCm);
    final category = HealthCalculator.getBMICategory(bmi);
    final weightToGoal = HealthCalculator.calculateWeightToGoal(
      currentWeight,
      goalWeight,
    );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.speed_rounded,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'BMI',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              if (bmi != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Color(category.colorValue),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    bmi.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),

          // Body Type Visual & Gauge Row
          Row(
            children: [
              // Body Type Image Placeholder
              Expanded(
                flex: 2,
                child: _BodyTypeVisual(bmi: bmi, category: category),
              ),
              const SizedBox(width: 16),
              // BMI Gauge
              Expanded(
                flex: 3,
                child: _BMIGauge(bmi: bmi, category: category),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Zone Legend
          _buildZoneLegend(),
          const SizedBox(height: 20),

          // Weight Stats
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildWeightStat(
                    'Current',
                    currentWeight,
                    Icons.monitor_weight_outlined,
                  ),
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: AppColors.textHint.withValues(alpha: 0.3),
                ),
                Expanded(
                  child: _buildWeightStat(
                    'Goal',
                    goalWeight,
                    Icons.flag_outlined,
                  ),
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: AppColors.textHint.withValues(alpha: 0.3),
                ),
                Expanded(
                  child: _buildDifferenceStat(weightToGoal),
                ),
              ],
            ),
          ),

          // Health Insight
          if (bmi != null) ...[
            const SizedBox(height: 16),
            _buildHealthInsight(bmi, category, weightToGoal),
          ],
        ],
      ),
    );
  }

  Widget _buildZoneLegend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildZoneItem('Under', const Color(0xFF64B5F6), '<18.5'),
        _buildZoneItem('Normal', const Color(0xFF81C784), '18.5-25'),
        _buildZoneItem('Over', const Color(0xFFFFB74D), '25-30'),
        _buildZoneItem('Obese', const Color(0xFFE57373), '30+'),
      ],
    );
  }

  Widget _buildZoneItem(String label, Color color, String range) {
    return Column(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          range,
          style: TextStyle(fontSize: 9, color: AppColors.textHint),
        ),
      ],
    );
  }

  Widget _buildWeightStat(String label, double? value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 18, color: AppColors.textHint),
        const SizedBox(height: 4),
        Text(
          value != null ? '${value.toStringAsFixed(1)}' : '--',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 11, color: AppColors.textHint),
        ),
      ],
    );
  }

  Widget _buildDifferenceStat(double? weightToGoal) {
    final isPositive = weightToGoal != null && weightToGoal > 0;
    final color = weightToGoal == null
        ? AppColors.textHint
        : (isPositive ? AppColors.error : AppColors.success);

    return Column(
      children: [
        Icon(
          isPositive ? Icons.trending_up : Icons.trending_down,
          size: 18,
          color: color,
        ),
        const SizedBox(height: 4),
        Text(
          weightToGoal != null
              ? '${isPositive ? "+" : ""}${weightToGoal.toStringAsFixed(1)}'
              : '--',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          'To Goal',
          style: TextStyle(fontSize: 11, color: AppColors.textHint),
        ),
      ],
    );
  }

  Widget _buildHealthInsight(
    double bmi,
    BMICategory category,
    double? weightToGoal,
  ) {
    String insight;
    IconData icon;
    Color color;

    if (category == BMICategory.normal) {
      insight = "Great! You're in a healthy BMI range. Keep it up! 💪";
      icon = Icons.check_circle_outline;
      color = AppColors.success;
    } else if (category == BMICategory.underweight) {
      insight = "Consider gaining some weight for optimal health.";
      icon = Icons.info_outline;
      color = const Color(0xFF64B5F6);
    } else if (category == BMICategory.overweight) {
      insight = "A little change in diet & activity can help reach your goal.";
      icon = Icons.lightbulb_outline;
      color = const Color(0xFFFFB74D);
    } else {
      insight = "Focus on gradual, sustainable changes for better health.";
      icon = Icons.favorite_outline;
      color = const Color(0xFFE57373);
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              insight,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Body type visual placeholder based on BMI
class _BodyTypeVisual extends StatelessWidget {
  final double? bmi;
  final BMICategory category;

  const _BodyTypeVisual({this.bmi, required this.category});

  String get _bodyTypeLabel {
    if (bmi == null) return 'Unknown';
    if (bmi! < 18.5) return 'Slim';
    if (bmi! < 25) return 'Fit';
    if (bmi! < 30) return 'Average';
    return 'Heavy';
  }

  IconData get _bodyTypeIcon {
    if (bmi == null) return Icons.person_outline;
    if (bmi! < 18.5) return Icons.accessibility_new;
    if (bmi! < 25) return Icons.directions_run;
    if (bmi! < 30) return Icons.person;
    return Icons.person;
  }

  @override
  Widget build(BuildContext context) {
    final color = bmi != null ? Color(category.colorValue) : AppColors.textHint;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Placeholder for body type image
          Container(
            width: 80,
            height: 100,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  _bodyTypeIcon,
                  size: 60,
                  color: color.withValues(alpha: 0.6),
                ),
                // Placeholder label
                Positioned(
                  bottom: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'IMG',
                      style: TextStyle(
                        fontSize: 8,
                        color: AppColors.textHint,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _bodyTypeLabel,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          Text(
            category.label,
            style: TextStyle(
              fontSize: 10,
              color: AppColors.textHint,
            ),
          ),
        ],
      ),
    );
  }
}

/// Semi-circular BMI gauge visualization
class _BMIGauge extends StatelessWidget {
  final double? bmi;
  final BMICategory category;

  const _BMIGauge({this.bmi, required this.category});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 90,
          width: 160,
          child: CustomPaint(
            size: const Size(160, 90),
            painter: _GaugePainter(bmi: bmi),
          ),
        ),
        const SizedBox(height: 6),
        // BMI Value below gauge
        Text(
          bmi?.toStringAsFixed(1) ?? '--',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: bmi != null
                ? Color(category.colorValue)
                : AppColors.textHint,
            height: 1,
          ),
        ),
        Text(
          'kg/m²',
          style: TextStyle(
            fontSize: 11,
            color: AppColors.textHint,
          ),
        ),
      ],
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double? bmi;

  _GaugePainter({this.bmi});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2 - 12;
    const strokeWidth = 14.0;
    const startAngle = math.pi;
    const sweepAngle = math.pi;

    final rect = Rect.fromCircle(center: center, radius: radius);

    // BMI ranges for arc sections (15-35 range = 20 units total)
    // 15-18.5 (Underweight): 3.5 units -> 17.5%
    // 18.5-25 (Normal): 6.5 units -> 32.5%
    // 25-30 (Overweight): 5 units -> 25%
    // 30-35 (Obese): 5 units -> 25%
    final sections = [
      _GaugeSection(0.175, const Color(0xFF64B5F6)), // Underweight
      _GaugeSection(0.325, const Color(0xFF81C784)), // Normal
      _GaugeSection(0.25, const Color(0xFFFFB74D)), // Overweight
      _GaugeSection(0.25, const Color(0xFFE57373)), // Obese
    ];

    // Draw background track
    final bgPaint = Paint()
      ..color = AppColors.background
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, startAngle, sweepAngle, false, bgPaint);

    // Draw colored sections
    double currentAngle = startAngle;
    for (final section in sections) {
      final paint = Paint()
        ..color = section.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth - 2
        ..strokeCap = StrokeCap.butt;

      final sectionSweep = sweepAngle * section.fraction;
      canvas.drawArc(rect, currentAngle, sectionSweep, false, paint);
      currentAngle += sectionSweep;
    }

    // Draw indicator needle
    if (bmi != null && bmi! > 0 && bmi! < 50) {
      // Map BMI to angle (15-35 range mapped to 0-180 degrees)
      final clampedBmi = bmi!.clamp(15.0, 35.0);
      final normalizedBmi = (clampedBmi - 15) / 20; // 0 to 1
      final needleAngle = startAngle + (sweepAngle * normalizedBmi);

      // Draw needle
      final needlePaint = Paint()
        ..color = AppColors.textPrimary
        ..style = PaintingStyle.fill;

      final needleLength = radius - 6;
      final needleEnd = Offset(
        center.dx + needleLength * math.cos(needleAngle),
        center.dy + needleLength * math.sin(needleAngle),
      );

      // Needle line
      canvas.drawLine(
        center,
        needleEnd,
        Paint()
          ..color = AppColors.textPrimary
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round,
      );

      // Center dot
      canvas.drawCircle(center, 5, needlePaint);
      canvas.drawCircle(
        center,
        2.5,
        Paint()..color = AppColors.surface,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _GaugePainter oldDelegate) {
    return oldDelegate.bmi != bmi;
  }
}

class _GaugeSection {
  final double fraction;
  final Color color;

  _GaugeSection(this.fraction, this.color);
}
