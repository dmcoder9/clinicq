import '../models/appointment.dart';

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
  final days = <DaySchedule>[];
  for (var i = 0; i < 7; i++) {
    final day = DateTime(monday.year, monday.month, monday.day + i);
    if (day.weekday > DateTime.friday) continue; // clinic is closed at weekends
    final booked = all.where((a) => _sameDay(a.clinicTime, day)).toList()
      ..sort((a, b) => a.clinicTime.compareTo(b.clinicTime));
    days.add(DaySchedule(day, booked));
  }
  return days;
}

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
