import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/appointment.dart';
import '../services/schedule.dart';
import '../utils/format.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key, required this.initialWeek});

  final DateTime initialWeek;

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  late final Future<List<Appointment>> _appointments = rootBundle
      .loadString('assets/data/appointments.json')
      .then(parseAppointments);
  late final DateTime _monday = mondayOf(widget.initialWeek);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Harbour Family Clinic')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              weekRange(_monday),
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Appointment>>(
              future: _appointments,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final week = weekSchedule(snapshot.data!, _monday);
                return ListView(
                  children: [for (final day in week) _DaySection(day)],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _DaySection extends StatelessWidget {
  const _DaySection(this.day);

  final DaySchedule day;

  @override
  Widget build(BuildContext context) {
    final count = day.appointments.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          tileColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          title: Text(
            dayTitle(day.day),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        if (count == 0)
          const ListTile(title: Text('No appointments'))
        else
          for (final a in day.appointments)
            ListTile(
              leading: Text(clock(a.clinicTime)),
              title: Text(a.patient),
              subtitle: Text(a.doctor),
              trailing: Text('${a.minutes} min'),
            ),
      ],
    );
  }
}
