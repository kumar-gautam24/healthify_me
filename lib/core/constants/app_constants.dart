/// Application-wide constants
class AppConstants {
  AppConstants._();

  static const String appName = 'BioTracker';
  static const String appVersion = '0.1.0';

  /// Default values for metrics
  static const double defaultWaterGlasses = 8.0;
  static const double defaultSleepHours = 8.0;
  static const double defaultSedentaryHours = 0.0;

  /// Health score range
  static const int minHealthScore = 1;
  static const int maxHealthScore = 10;

  /// Chart date ranges
  static const int defaultChartDays = 7;
  static const int maxChartDays = 30;
}

