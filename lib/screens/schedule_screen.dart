import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/appointment.dart';
import '../models/clinic_hours.dart';
import '../services/schedule.dart';
import '../utils/format.dart';
import 'reschedule_sheet.dart';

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
  late DateTime _monday = mondayOf(widget.initialWeek);

  void _moveWeek(int weeks) {
    setState(() {
      _monday = DateTime(_monday.year, _monday.month, _monday.day + 7 * weeks);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Harbour Family Clinic')),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                tooltip: 'Previous week',
                onPressed: () => _moveWeek(-1),
              ),
              Text(
                weekRange(_monday),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                tooltip: 'Next week',
                onPressed: () => _moveWeek(1),
              ),
            ],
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
    final hours = clinicHours[day.day.weekday];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          tileColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          title: Text(
            dayTitle(day.day),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: hours == null ? null : Text('Open ${hoursLabel(hours)}'),
          trailing: Text(count == 1 ? '1 appointment' : '$count appointments'),
        ),
        if (count == 0)
          const ListTile(title: Text('No appointments'))
        else
          for (final a in day.appointments)
            ListTile(
              leading: Text(clock(a.clinicTime)),
              title: Text(a.patient),
              subtitle: Text('${a.doctor} · ${a.reason}'),
              trailing: Text('${a.minutes} min'),
              onLongPress: () => showRescheduleSheet(context, a),
            ),
      ],
    );
  }
}
