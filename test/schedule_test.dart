import 'dart:io';

import 'package:clinicq/models/appointment.dart';
import 'package:clinicq/services/schedule.dart';
import 'package:clinicq/utils/format.dart';
import 'package:flutter_test/flutter_test.dart';

final appointments = parseAppointments(
  File('assets/data/appointments.json').readAsStringSync(),
);

void main() {
  test('mondayOf finds the Monday of any day', () {
    expect(mondayOf(DateTime(2026, 12, 7)), DateTime(2026, 12, 7));
    expect(mondayOf(DateTime(2026, 12, 10)), DateTime(2026, 12, 7));
    expect(mondayOf(DateTime(2026, 12, 13)), DateTime(2026, 12, 7));
  });

  test('each day lists its appointments in time order', () {
    for (final day in weekSchedule(appointments, DateTime(2026, 12, 7))) {
      final times = [for (final a in day.appointments) a.clinicTime];
      expect(times, [...times]..sort());
    }
  });

  test('all 98 real bookings show exactly once', (){
    final shown = [
      for (var w = 0; w < 4; w++)
        for (final day in weekSchedule(appointments, DateTime(2026, 11, 23 + 7 * w)))
          ...day.appointments,
    ];
    final real = appointments.where((a) => !a.id.startsWith('TEST')).toList();
    print('${shown.length} of ${real.length} shown');
    for (final a in real.where((a) => !shown.contains(a))){
      print('missing ${a.id}: ${dayTitle(a.clinicTime)} ${clock(a.clinicTime)}');
    }
    expect(shown, unorderedEquals(real));
  });
}
