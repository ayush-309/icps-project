import 'package:flutter/material.dart';
import 'package:home_automation/screens/start_screen.dart';
import 'package:home_automation/widgets/appliance_priority.dart';

class PrioritizationScreen extends StatelessWidget {
  const PrioritizationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assign Priorities'),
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
            AppliancePriority(appliance: redBulb),
            const SizedBox(height: 6),
            AppliancePriority(appliance: greenBulb),
            const SizedBox(height: 6),
            AppliancePriority(appliance: socket),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
