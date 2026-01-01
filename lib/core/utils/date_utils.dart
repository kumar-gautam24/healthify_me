/// Date utility functions for calendar and log display
class AppDateUtils {
  AppDateUtils._();

  /// Days of the week
  static const List<String> weekDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  /// Months
  static const List<String> months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];

  static const List<String> shortMonths = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  /// Check if two dates are the same day
  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// Check if date is today
  static bool isToday(DateTime date) {
    return isSameDay(date, DateTime.now());
  }

  /// Get start of day
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  /// Get end of day
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59);
  }

  /// Get start of month
  static DateTime startOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }

  /// Get number of days in month
  static int daysInMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0).day;
  }

  /// Get weekday of first day in month (1 = Monday, 7 = Sunday)
  static int firstWeekdayOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1).weekday;
  }

  /// Get all dates in a month for calendar grid
  static List<DateTime?> getMonthDates(DateTime date) {
    final daysCount = daysInMonth(date);
    final firstWeekday = firstWeekdayOfMonth(date);

    final dates = <DateTime?>[];

    // Add empty slots for days before first day of month
    for (int i = 1; i < firstWeekday; i++) {
      dates.add(null);
    }

    // Add all days of the month
    for (int i = 1; i <= daysCount; i++) {
      dates.add(DateTime(date.year, date.month, i));
    }

    return dates;
  }

  /// Format date as "Mon, Jan 1"
  static String formatShort(DateTime date) {
    final dayName = weekDays[date.weekday - 1];
    final monthName = shortMonths[date.month - 1];
    return '$dayName, $monthName ${date.day}';
  }

  /// Format date as "January 2025"
  static String formatMonthYear(DateTime date) {
    return '${months[date.month - 1]} ${date.year}';
  }

  /// Format date as "1 Jan 2025"
  static String formatDayMonthYear(DateTime date) {
    return '${date.day} ${shortMonths[date.month - 1]} ${date.year}';
  }

  /// Format time as "14:30"
  static String formatTime(DateTime date) {
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  /// Format as relative time (Today, Yesterday, or date)
  static String formatRelative(DateTime date) {
    final now = DateTime.now();
    if (isSameDay(date, now)) return 'Today';
    if (isSameDay(date, now.subtract(const Duration(days: 1)))) return 'Yesterday';
    return formatDayMonthYear(date);
  }

  /// Get previous month
  static DateTime previousMonth(DateTime date) {
    return DateTime(date.year, date.month - 1, 1);
  }

  /// Get next month
  static DateTime nextMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 1);
  }

  /// Get days ago
  static int daysAgo(DateTime date) {
    return DateTime.now().difference(startOfDay(date)).inDays;
  }
}

