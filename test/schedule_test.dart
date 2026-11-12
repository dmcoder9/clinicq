import 'dart:io';

import 'package:clinicq/models/appointment.dart';
import 'package:clinicq/services/schedule.dart';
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
}
