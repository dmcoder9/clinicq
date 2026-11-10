import 'package:flutter/material.dart';

import 'screens/schedule_screen.dart';

void main() => runApp(const ClinicQApp());

class ClinicQApp extends StatelessWidget {
  const ClinicQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ClinicQ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      // The demo data covers 23 Nov – 19 Dec 2026.
      home: ScheduleScreen(initialWeek: DateTime(2026, 12, 7)),
    );
  }
}
