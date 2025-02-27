import 'package:flutter/material.dart';
import 'package:home_automation/models/appliance.dart';
import 'package:home_automation/screens/start_screen.dart';
import 'package:http/http.dart' as http;

class ApplianceItem extends StatefulWidget {
  ApplianceItem({super.key, required this.appliance});

  Appliance appliance;

  @override
  State<StatefulWidget> createState() {
    return _ApplianceItemState(appliance);
  }
}

class _ApplianceItemState extends State<ApplianceItem> {
  _ApplianceItemState(this.appliance);

  void toggleApplianceState() {
    setState(() {
      appliance.state == false
          ? appliance.state = true
          : appliance.state = false;
      if (appliance == redBulb) {
        if (appliance.state) {
          sendCommand('/relay1off');
        } else {
          sendCommand('/relay1on');
        }
      }
      if (appliance == greenBulb) {
        if (appliance.state) {
          sendCommand('/relay2off');
        } else {
          sendCommand('/relay2on');
        }
      }
      if (appliance == socket) {
        if (appliance.state) {
          sendCommand('/relay3off');
        } else {
          sendCommand('/relay3on');
        }
      }
      print(appliance.appName);
      print(appliance.state);
    });
  }

  Appliance appliance;
  @override
  Widget build(BuildContext context) {
    return Card(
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
            child: ElevatedButton(
              onPressed: () {
                toggleApplianceState();
              },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(
                  const Color.fromARGB(51, 27, 22, 0),
                ),
              ),
              child: Text(
                appliance.state == false ? 'ON' : 'OFF',
                style: const TextStyle(fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> sendCommand(String command) async {
    final response = await http.get(Uri.parse('http://192.168.137.47$command'));

    if (response.statusCode == 200) {
      print('Command sent successfully');
    } else {
      print('Failed to send command. Status code: ${response.statusCode}');
    }
  }
}
