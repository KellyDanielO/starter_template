import 'package:intl/intl.dart';

class AppFormat {
  const AppFormat._();

  static final NumberFormat _naira = NumberFormat.currency(
    locale: 'en_NG',
    symbol: '₦',
    decimalDigits: 0,
  );

  static String naira(num amount) => _naira.format(amount);

  static String signedNaira(num amount) =>
      '${amount < 0 ? '−' : '+'}${_naira.format(amount.abs())}';

  static String compact(num value) => NumberFormat.compact().format(value);

  static String percent(num value, {int decimals = 1}) =>
      '${value.toStringAsFixed(decimals)}%';

  static String shortDate(DateTime date) => DateFormat('d MMM').format(date);

  static String longDate(DateTime date) =>
      DateFormat('d MMMM yyyy').format(date.toLocal());

  static String monthYear(DateTime date) => DateFormat('MMM yyyy').format(date);

  /// Time only for today, day and month this year, full date otherwise.
  static String smartDate(DateTime value) {
    final now = DateTime.now();
    final date = value.toLocal();
    if (_isSameDay(date, now)) return DateFormat('h:mm a').format(date);
    if (date.year == now.year) return DateFormat('d MMM, h:mm a').format(date);
    return DateFormat('d MMM yyyy, h:mm a').format(date);
  }

  static String relativeDay(DateTime value) {
    final date = value.toLocal();
    final now = DateTime.now();
    final days = DateTime(
      now.year,
      now.month,
      now.day,
    ).difference(DateTime(date.year, date.month, date.day)).inDays;
    if (days <= 0) return 'Today, ${DateFormat('h:mm a').format(date)}';
    if (days == 1) return 'Yesterday, ${DateFormat('h:mm a').format(date)}';
    return DateFormat('d MMM, h:mm a').format(date);
  }

  static String timeAgo(DateTime value) {
    final elapsed = DateTime.now().difference(value);
    if (elapsed.inMinutes < 1) return 'Now';
    if (elapsed.inMinutes < 60) return '${elapsed.inMinutes}m';
    if (elapsed.inHours < 24) return '${elapsed.inHours}h';
    if (elapsed.inDays < 7) return '${elapsed.inDays}d';
    return DateFormat('d MMM').format(value.toLocal());
  }

  static String greeting([DateTime? at]) {
    final hour = (at ?? DateTime.now()).hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }
}

bool _isSameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
