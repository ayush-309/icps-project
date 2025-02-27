import 'package:flutter/material.dart';
import 'package:home_automation/screens/start_screen.dart';
import 'package:home_automation/widgets/appliance_item.dart';

class ApplianceScreen extends StatelessWidget {
  const ApplianceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appliance Control'),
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
            ApplianceItem(appliance: redBulb),
            const SizedBox(height: 6),
            ApplianceItem(appliance: greenBulb),
            const SizedBox(height: 6),
            ApplianceItem(appliance: socket),
          ],
        ),
      ),
    );
  }
}
