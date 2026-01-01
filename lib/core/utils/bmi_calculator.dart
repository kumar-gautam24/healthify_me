import 'package:healthify_me/core/constants/symptoms.dart';

/// BMI and BMR calculator utility
class HealthCalculator {
  HealthCalculator._();

  /// Calculate BMI from weight (kg) and height (cm)
  static double? calculateBMI(double? weightKg, double? heightCm) {
    if (weightKg == null || heightCm == null || heightCm == 0) return null;
    final heightM = heightCm / 100;
    return weightKg / (heightM * heightM);
  }

  /// Get BMI category based on value
  static BMICategory getBMICategory(double? bmi) {
    if (bmi == null) return BMICategory.unknown;
    if (bmi < 18.5) return BMICategory.underweight;
    if (bmi < 25) return BMICategory.normal;
    if (bmi < 30) return BMICategory.overweight;
    return BMICategory.obese;
  }

  /// Calculate BMR using Mifflin-St Jeor equation
  /// For men: BMR = 10W + 6.25H - 5A + 5
  /// For women: BMR = 10W + 6.25H - 5A - 161
  static double? calculateBMR({
    double? weightKg,
    double? heightCm,
    int? age,
    Gender? gender,
  }) {
    if (weightKg == null || heightCm == null || age == null || gender == null) {
      return null;
    }

    final base = (10 * weightKg) + (6.25 * heightCm) - (5 * age);
    return gender == Gender.male ? base + 5 : base - 161;
  }

  /// Calculate TDEE (Total Daily Energy Expenditure)
  static double? calculateTDEE({
    double? weightKg,
    double? heightCm,
    int? age,
    Gender? gender,
    ActivityLevel? activityLevel,
  }) {
    final bmr = calculateBMR(
      weightKg: weightKg,
      heightCm: heightCm,
      age: age,
      gender: gender,
    );
    if (bmr == null || activityLevel == null) return null;
    return bmr * activityLevel.multiplier;
  }

  /// Calculate ideal weight range using Devine formula
  static (double, double)? calculateIdealWeightRange(
    double? heightCm,
    Gender? gender,
  ) {
    if (heightCm == null || gender == null) return null;

    final heightInches = heightCm / 2.54;
    final inchesOver5Feet = heightInches - 60;

    if (inchesOver5Feet < 0) return null;

    double idealWeight;
    if (gender == Gender.male) {
      idealWeight = 50 + (2.3 * inchesOver5Feet);
    } else {
      idealWeight = 45.5 + (2.3 * inchesOver5Feet);
    }

    // Return a range of ±10%
    return (idealWeight * 0.9, idealWeight * 1.1);
  }

  /// Calculate weight change needed to reach goal
  static double? calculateWeightToGoal(double? current, double? goal) {
    if (current == null || goal == null) return null;
    return goal - current;
  }

  /// Estimate weeks to reach goal (assuming 0.5kg per week healthy loss)
  static int? estimateWeeksToGoal(double? current, double? goal) {
    final diff = calculateWeightToGoal(current, goal);
    if (diff == null) return null;
    return (diff.abs() / 0.5).ceil();
  }
}

/// BMI categories
enum BMICategory {
  unknown('Unknown', '--', 0x808080),
  underweight('Underweight', '< 18.5', 0xFF9800),
  normal('Normal', '18.5 - 24.9', 0x4CAF50),
  overweight('Overweight', '25 - 29.9', 0xFFC107),
  obese('Obese', '≥ 30', 0xF44336);

  final String label;
  final String range;
  final int colorValue;

  const BMICategory(this.label, this.range, this.colorValue);
}
