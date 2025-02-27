import 'package:flutter/material.dart';
import 'package:home_automation/screens/start_screen.dart';
import 'package:home_automation/widgets/appliance_scheduler.dart';

class SchedulingScreen extends StatelessWidget {
  const SchedulingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Schedule devices'),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 8),
            ),
            ApplianceScheduler(appliance: redBulb),
            const SizedBox(height: 12),
            ApplianceScheduler(appliance: greenBulb),
            const SizedBox(height: 12),
            ApplianceScheduler(appliance: socket),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
