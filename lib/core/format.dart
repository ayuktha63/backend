/// Formatting helpers shared by every screen.
abstract final class Fmt {
  static const months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  static const weekdaysShort = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  /// ₹ with Indian digit grouping: 120000 → ₹1,20,000.
  static String money(int amount) {
    final negative = amount < 0;
    final digits = amount.abs().toString();
    String grouped;
    if (digits.length <= 3) {
      grouped = digits;
    } else {
      final last3 = digits.substring(digits.length - 3);
      var rest = digits.substring(0, digits.length - 3);
      final parts = <String>[];
      while (rest.length > 2) {
        parts.insert(0, rest.substring(rest.length - 2));
        rest = rest.substring(0, rest.length - 2);
      }
      if (rest.isNotEmpty) parts.insert(0, rest);
      grouped = '${parts.join(',')},$last3';
    }
    return '${negative ? '-' : ''}₹$grouped';
  }

  /// Countdown: 1:04:09 when there are hours, otherwise 4:09.
  static String countdown(Duration d) {
    final total = d.inSeconds < 0 ? 0 : d.inSeconds;
    final h = total ~/ 3600, m = (total % 3600) ~/ 60, s = total % 60;
    final mm = m.toString().padLeft(2, '0'), ss = s.toString().padLeft(2, '0');
    return h > 0 ? '$h:$mm:$ss' : '$m:$ss';
  }

  /// Minutes after midnight → "09:00 AM" (slot labels keep the leading zero).
  static String slot(int minutes) {
    final h24 = minutes ~/ 60, m = minutes % 60;
    final h12 = h24 % 12 == 0 ? 12 : h24 % 12;
    return '${h12.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')} ${h24 < 12 ? 'AM' : 'PM'}';
  }

  /// Wall-clock time for log entries and chat: "4:02 PM".
  static String clock(DateTime t) {
    final h12 = t.hour % 12 == 0 ? 12 : t.hour % 12;
    return '$h12:${t.minute.toString().padLeft(2, '0')} ${t.hour < 12 ? 'AM' : 'PM'}';
  }

  static String weekday(DateTime d) => weekdaysShort[d.weekday - 1];

  /// "21 May 2024"
  static String date(DateTime d) => '${d.day} ${months[d.month - 1]} ${d.year}';

  /// "21 May 2024, 10:00 AM"
  static String dateTime(DateTime d) => '${date(d)}, ${slot(d.hour * 60 + d.minute)}';

  /// "21 May, 10:00 AM"
  static String shortDateTime(DateTime d) => '${d.day} ${months[d.month - 1].substring(0, 3)}, ${slot(d.hour * 60 + d.minute)}';

  /// "May 2024", or "Sep – Oct 2026" when a range spans two months.
  static String monthSpan(DateTime from, DateTime to) {
    if (from.month == to.month && from.year == to.year) return '${months[from.month - 1]} ${from.year}';
    final a = months[from.month - 1].substring(0, 3), b = months[to.month - 1].substring(0, 3);
    return from.year == to.year ? '$a – $b ${to.year}' : '$a ${from.year} – $b ${to.year}';
  }

  /// "Mon, Tue and Fri"
  static String joinAnd(List<String> items) {
    if (items.isEmpty) return '';
    if (items.length == 1) return items.first;
    return '${items.sublist(0, items.length - 1).join(', ')} and ${items.last}';
  }

  static String fileSize(int bytes) {
    if (bytes >= 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    if (bytes >= 1024) return '${(bytes / 1024).round()} KB';
    return '$bytes B';
  }

  static String relative(DateTime then, DateTime now) {
    final diff = now.difference(then);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(then.year, then.month, then.day);
    if (day == today) return diff.inHours == 1 ? '1 hour ago' : '${diff.inHours} hours ago';
    if (today.difference(day).inDays == 1) return 'Yesterday, ${clock(then)}';
    return '${then.day} ${months[then.month - 1].substring(0, 3)}, ${clock(then)}';
  }

  static String initials(String name) {
    final parts = name.replaceFirst(RegExp(r'^Dr\.?\s+'), '').trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}
