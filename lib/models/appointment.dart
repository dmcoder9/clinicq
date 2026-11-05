import 'dart:convert';

/// Lagos time (WAT) is UTC+1 all year; Nigeria has no daylight saving.
const clinicUtcOffset = Duration(hours: 1);

class Appointment {
  const Appointment({
    required this.id,
    required this.patient,
    required this.doctor,
    required this.reason,
    required this.start,
    required this.minutes,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) => Appointment(
        id: json['id'] as String,
        patient: json['patient'] as String,
        doctor: json['doctor'] as String,
        reason: json['reason'] as String,
        start: DateTime.parse(json['start'] as String),
        minutes: json['minutes'] as int,
      );

  final String id;
  final String patient;
  final String doctor;
  final String reason;

  /// When the appointment starts, in UTC, as the booking portal sends it.
  final DateTime start;
  final int minutes;

  /// When the appointment starts on the clinic's clock, whatever time zone
  /// the device is set to. Use this for anything shown or grouped by day.
  DateTime get clinicTime => start.add(clinicUtcOffset);
}

List<Appointment> parseAppointments(String source) {
  final data = jsonDecode(source) as Map<String, dynamic>;
  return [
    for (final a in data['appointments'] as List)
      Appointment.fromJson(a as Map<String, dynamic>),
  ];
}
