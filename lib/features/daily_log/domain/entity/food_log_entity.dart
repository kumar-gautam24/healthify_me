import 'package:equatable/equatable.dart';

import 'package:healthify_me/core/constants/food_categories.dart';

/// Food log entity for domain layer
class FoodLogEntity extends Equatable {
  final String? id;
  final String? foodName;
  final int? calories;
  final double? proteinG;
  final double? carbsG;
  final double? fatG;
  final MealType? mealType;
  final List<FoodCategory>? categories;
  final DateTime? timestamp;
  final String? notes;

  const FoodLogEntity({
    this.id,
    this.foodName,
    this.calories,
    this.proteinG,
    this.carbsG,
    this.fatG,
    this.mealType,
    this.categories,
    this.timestamp,
    this.notes,
  });

  @override
  List<Object?> get props => [id, foodName, calories, timestamp];

  /// Check if food is categorized as junk
  bool get isJunk =>
      categories?.contains(FoodCategory.junk) == true ||
      categories?.contains(FoodCategory.fried) == true ||
      categories?.contains(FoodCategory.highSugar) == true;

  /// Check if food is categorized as healthy
  bool get isHealthy =>
      categories?.contains(FoodCategory.healthy) == true ||
      categories?.contains(FoodCategory.fruits) == true ||
      categories?.contains(FoodCategory.vegetables) == true;
}
