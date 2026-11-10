const _weekdays = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

/// "Saturday 12 Dec"
String dayTitle(DateTime d) =>
    '${_weekdays[d.weekday - 1]} ${d.day} ${_months[d.month - 1]}';

/// "09:30"
String clock(DateTime d) =>
    '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

/// "7 – 13 Dec 2026", or "30 Nov – 6 Dec 2026" across a month boundary.
String weekRange(DateTime monday) {
  final sunday = DateTime(monday.year, monday.month, monday.day + 6);
  final end = '${sunday.day} ${_months[sunday.month - 1]} ${sunday.year}';
  return monday.month == sunday.month
      ? '${monday.day} – $end'
      : '${monday.day} ${_months[monday.month - 1]} – $end';
}
