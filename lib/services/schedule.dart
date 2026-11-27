import '../models/appointment.dart';
import '../models/clinic_hours.dart';

class DaySchedule {
  const DaySchedule(this.day, this.appointments);

  final DateTime day;
  final List<Appointment> appointments;
}

/// The Monday of the week that [d] falls in.
DateTime mondayOf(DateTime d) =>
    DateTime(d.year, d.month, d.day - (d.weekday - 1));

/// One entry per open day of the week containing [anyDay], each with that
/// day's appointments in time order (clinic time).
List<DaySchedule> weekSchedule(List<Appointment> all, DateTime anyDay) {
  final monday = mondayOf(anyDay);
  final byDay = _groupByDay(all.where(_withinOpeningHours));
  final days = <DaySchedule>[];
  for (var i = 0; i < 7; i++) {
    final day = DateTime(monday.year, monday.month, monday.day + i);
    if (day.weekday > DateTime.friday) continue; // clinic is closed at weekends
    days.add(DaySchedule(day, byDay[_key(day)] ?? const []));
  }
  return days;
}

/// Groups appointments by clinic day once, instead of scanning the
/// whole list for every day.
Map<String, List<Appointment>> _groupByDay(Iterable<Appointment> all) {
  final byDay = <String, List<Appointment>>{};
  for (final a in all) {
    byDay.putIfAbsent(_key(a.clinicTime), () => []).add(a);
  }
  for (final list in byDay.values) {
    list.sort((a, b) => a.clinicTime.compareTo(b.clinicTime));
  }
  return byDay;
}

String _key(DateTime d) => '${d.year}-${d.month}-${d.day}';

/// Hides bookings made outside opening hours, such as the booking
/// portal's test bookings.
bool _withinOpeningHours(Appointment a) {
  final hours = clinicHours[a.start.weekday];
  return hours != null &&
      a.start.hour >= hours.open &&
      a.start.hour < hours.close;
}
