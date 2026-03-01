import 'package:flutter/material.dart';

class SchedulePickupScreen extends StatelessWidget {
  const SchedulePickupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Schedule Pickup")),
      body: const Center(
        child: Text(
          "Schedule Your Pickup Here",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
