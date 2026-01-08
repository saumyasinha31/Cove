/// Date utility functions for the application
class DateUtils {
  /// Format a DateTime to a readable string (e.g., "Jan 15, 2024")
  static String formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
  
  /// Format a DateTime to a short string (e.g., "Jan 15")
  static String formatDateShort(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    
    return '${months[date.month - 1]} ${date.day}';
  }
  
  /// Format a DateTime to ISO 8601 date string (YYYY-MM-DD)
  static String formatDateISO(DateTime date) {
    return date.toIso8601String().split('T')[0];
  }
  
  /// Parse an ISO 8601 date string to DateTime
  static DateTime? parseDateISO(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return null;
    }
  }
  
  /// Get the start of the day (00:00:00)
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
  
  /// Get the end of the day (23:59:59.999)
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }
  
  /// Check if two dates are on the same day
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
           date1.month == date2.month &&
           date1.day == date2.day;
  }
  
  /// Check if a date is today
  static bool isToday(DateTime date) {
    return isSameDay(date, DateTime.now());
  }
  
  /// Check if a date is yesterday
  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return isSameDay(date, yesterday);
  }
  
  /// Check if a date is tomorrow
  static bool isTomorrow(DateTime date) {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return isSameDay(date, tomorrow);
  }
  
  /// Get the number of days between two dates
  static int daysBetween(DateTime from, DateTime to) {
    from = startOfDay(from);
    to = startOfDay(to);
    return to.difference(from).inDays;
  }
  
  /// Get a list of dates in a month
  static List<DateTime> getDatesInMonth(DateTime month) {
    final lastDay = DateTime(month.year, month.month + 1, 0);
    
    final dates = <DateTime>[];
    for (int day = 1; day <= lastDay.day; day++) {
      dates.add(DateTime(month.year, month.month, day));
    }
    
    return dates;
  }
  
  /// Get the first day of the week for a given date (Monday = 1)
  static DateTime getFirstDayOfWeek(DateTime date) {
    final daysFromMonday = date.weekday - 1;
    return date.subtract(Duration(days: daysFromMonday));
  }
  
  /// Get the last day of the week for a given date (Sunday = 7)
  static DateTime getLastDayOfWeek(DateTime date) {
    final daysToSunday = 7 - date.weekday;
    return date.add(Duration(days: daysToSunday));
  }
  
  /// Get a relative date string (e.g., "Today", "Yesterday", "2 days ago")
  static String getRelativeDateString(DateTime date) {
    final now = DateTime.now();
    final difference = daysBetween(date, now);
    
    if (difference == 0) return 'Today';
    if (difference == -1) return 'Yesterday';
    if (difference == 1) return 'Tomorrow';
    if (difference < -1) return '${-difference} days ago';
    if (difference > 1) return 'In $difference days';
    
    return formatDate(date);
  }
  
  /// Format a DateTime to month and year string (e.g., "January 2024")
  static String formatMonth(DateTime date) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    
    return '${months[date.month - 1]} ${date.year}';
  }
  
  /// Check if two dates are in the same month
  static bool isSameMonth(DateTime date1, DateTime date2) {
    return date1.year == date2.year && date1.month == date2.month;
  }
}