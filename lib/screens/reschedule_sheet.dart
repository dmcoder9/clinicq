import 'package:flutter/material.dart';

import '../models/appointment.dart';
import '../utils/format.dart';

/// Work in progress: moving an appointment to another slot.
/// Not ready for release: it doesn't save anything yet.
Future<void> showRescheduleSheet(BuildContext context, Appointment a) {
  return showModalBottomSheet<void>(
    context: context,
    builder: (context) => Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Reschedule ${a.patient}',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text('Now: ${dayTitle(a.clinicTime)} at ${clock(a.clinicTime)}'),
          const SizedBox(height: 16),
          const Text('Choosing a new slot is coming soon.'),
        ],
      ),
    ),
  );
}
