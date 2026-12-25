/// Lightweight date formatting helpers used across Coordina.
class DateFormatter {
  DateFormatter._();

  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// Formats a [DateTime] as `Dec 29`.
  static String formatShortDate(DateTime date) {
    final month = _months[date.month - 1];
    final day = date.day.toString().padLeft(2, '0');
    return '$month $day';
  }

  /// Formats a [DateTime] as `Dec 29, 2026`.
  static String formatFullDate(DateTime date) {
    return '${formatShortDate(date)}, ${date.year}';
  }

  /// Returns a compact relative countdown such as `Today`, `In 4d`, or `3d ago`.
  static String formatRelativeDays(DateTime target, {DateTime? from}) {
    final now = from ?? DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final goal = DateTime(target.year, target.month, target.day);
    final diff = goal.difference(today).inDays;

    if (diff == 0) return 'Today';
    if (diff > 0) return 'In ${diff}d';
    return '${diff.abs()}d ago';
  }
}
