import 'package:flutter/material.dart';
import 'package:home_automation/models/appliance.dart';

class AppliancePriority extends StatefulWidget {
  AppliancePriority({super.key, required this.appliance});

  Appliance appliance;

  @override
  State<StatefulWidget> createState() {
    return _AppliancePriorityState(appliance);
  }
}

class _AppliancePriorityState extends State<AppliancePriority> {
  final TextEditingController _ratingController = TextEditingController();
  _AppliancePriorityState(this.appliance);

  Appliance appliance;

  num getApplianceRating() {
    return int.tryParse(_ratingController.text) ?? 0.0;
  }

  void submitRatingData() {
    setState(() {
      appliance.priority = getApplianceRating();
      print(appliance.appName);
      print(appliance.priority);
    });
  }

  @override
  void dispose() {
    _ratingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          margin: const EdgeInsets.all(8),
          shadowColor: Colors.white38,
          clipBehavior: Clip.hardEdge,
          child: Stack(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 20,
                  ),
                  child: Text(
                    appliance.appName,
                    style: const TextStyle(fontSize: 24, color: Colors.white),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                bottom: 0,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: 162, // Adjust the width as needed
                    child: TextField(
                      controller: _ratingController,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'Enter Appliance priority',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        TextButton(
          onPressed: () {
            submitRatingData();
          },
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(
              const Color.fromARGB(51, 32, 26, 1),
            ),
          ),
          child: const Text(
            'Set priority',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ],
    );
  }
}
