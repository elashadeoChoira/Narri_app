import 'package:intl/intl.dart';

/// Date, time, and duration formatters matching the naari prototype.
abstract final class DateTimeFormatter {
  static String formatMmSs(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  static String formatCompactTime(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  static String formatChatTimestamp(int dayOffset, [DateTime? now]) {
    final base = now ?? DateTime.now();
    final target = base.add(Duration(days: dayOffset));
    final dayLabel = dayOffset == 0
        ? 'Today'
        : DateFormat('d MMM', 'en_IN').format(target);
    final timeLabel = DateFormat('hh:mm a').format(target);
    return '$dayLabel · $timeLabel';
  }

  static String formatShortDateOffset(int dayOffset, [DateTime? now]) {
    final base = now ?? DateTime.now();
    final target = base.add(Duration(days: dayOffset));
    return DateFormat('d MMM', 'en_IN').format(target);
  }

  static String formatFullDate(DateTime date) {
    return DateFormat('d MMM yyyy', 'en_IN').format(date);
  }
}
