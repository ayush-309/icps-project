import 'package:flutter/material.dart';
import 'package:home_automation/screens/start_screen.dart';
import 'package:home_automation/widgets/appliance_energy.dart';

class EnergyScreen extends StatelessWidget {
  const EnergyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Energy Monitoring'),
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
            ApplianceEnergy(appliance: redBulb),
            const SizedBox(height: 6),
            ApplianceEnergy(appliance: greenBulb),
            const SizedBox(height: 6),
            ApplianceEnergy(appliance: socket),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
