/// Hive box names and type IDs
class HiveBoxes {
  HiveBoxes._();

  /// Box names
  static const String profile = 'profile';
  static const String foodLogs = 'food_logs';
  static const String weightLogs = 'weight_logs';
  static const String measurements = 'measurements';
  static const String dailyEntries = 'daily_entries';

  /// Type IDs for Hive adapters
  static const int profileTypeId = 0;
  static const int foodLogTypeId = 1;
  static const int weightLogTypeId = 2;
  static const int measurementTypeId = 3;
  static const int dailyEntryTypeId = 4;
}
