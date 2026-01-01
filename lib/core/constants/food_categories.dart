/// Food category tags for tracking eating habits
enum FoodCategory {
  healthy('Healthy', '🥗'),
  junk('Junk Food', '🍔'),
  homeCooked('Home Cooked', '🏠'),
  restaurant('Restaurant', '🍽️'),
  processed('Processed', '📦'),
  fruits('Fruits', '🍎'),
  vegetables('Vegetables', '🥦'),
  proteinRich('Protein Rich', '🥩'),
  highSugar('High Sugar', '🍬'),
  fried('Fried', '🍟'),
  dairy('Dairy', '🥛'),
  grains('Grains', '🌾'),
  beverages('Beverages', '🥤');

  final String label;
  final String emoji;

  const FoodCategory(this.label, this.emoji);

  String get displayName => '$emoji $label';
}

/// Meal types for food logging
enum MealType {
  breakfast('Breakfast', '🌅'),
  lunch('Lunch', '☀️'),
  dinner('Dinner', '🌙'),
  snack('Snack', '🍪');

  final String label;
  final String emoji;

  const MealType(this.label, this.emoji);

  String get displayName => '$emoji $label';
}
