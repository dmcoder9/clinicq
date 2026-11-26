/// Harbour Family Clinic opening hours on the clinic's clock, by weekday.
/// A weekday that isn't listed is a day the clinic is closed.
const clinicHours = <int, ({int open, int close})>{
  DateTime.monday: (open: 8, close: 18),
  DateTime.tuesday: (open: 8, close: 18),
  DateTime.wednesday: (open: 8, close: 18),
  DateTime.thursday: (open: 8, close: 18),
  DateTime.friday: (open: 8, close: 18),
  DateTime.saturday: (open: 9, close: 13),
};

/// Whether the clinic opens on [weekday] (DateTime.monday to DateTime.sunday).
bool isOpenOn(int weekday) => clinicHours.containsKey(weekday);

/// "08:00 – 18:00"
String hoursLabel(({int open, int close}) hours) =>
    '${_hh(hours.open)}:00 – ${_hh(hours.close)}:00';

String _hh(int hour) => hour.toString().padLeft(2, '0');
