import 'dart:async';
import 'package:flutter/material.dart';
import 'package:home_automation/models/appliance.dart';
import 'package:http/http.dart' as http;

class ApplianceScheduler extends StatefulWidget {
  const ApplianceScheduler({Key? key, required this.appliance}) : super(key: key);

  final Appliance appliance;

  @override
  State<StatefulWidget> createState() {
    return _ApplianceSchedulerState(appliance);
  }
}

class _ApplianceSchedulerState extends State<ApplianceScheduler> {
  late TextEditingController _timeController;
  late DateTime _selectedTime;
  late Timer _timer;

  _ApplianceSchedulerState(this.appliance);

  Appliance appliance;

  @override
  void initState() {
    super.initState();
    _timeController = TextEditingController();
    _selectedTime = _calculateInitialTime();
    // Set the timer for a more reasonable interval (e.g., 1 minute)
    _timer = Timer.periodic(const Duration(minutes: 1), _checkScheduledTask);
  }

  DateTime _calculateInitialTime() {
    // Use appliance information to calculate a unique initial time
    return DateTime.now().add(
      Duration(
        minutes: widget.appliance.hashCode % 60,
      ),
    );
  }

  void _checkScheduledTask(Timer timer) {
    final DateTime now = DateTime.now();
    if (_selectedTime.isBefore(now)) {
      // Perform your task here
      _performTask();
      // Set the next scheduled time (e.g., 24 hours later)
      _selectedTime = _calculateInitialTime();
      _timeController.text =
          _formatDateTime(_selectedTime); // Update the UI if needed
    }
  }

  // void _performTask() {
  //   print('Task performed at $_selectedTime for ${widget.appliance.appName}');
  //   setState(() {
  //     appliance.state = true;
  //     if (appliance.appName == 'Red Bulb') {
  //       if (appliance.state) {
  //         sendCommand('/relay1off');
  //       } else {
  //         sendCommand('/relay1on');
  //       }
  //     }
  //     if (appliance.appName == 'Green Bulb') {
  //       if (appliance.state) {
  //         sendCommand('/relay2off');
  //       } else {
  //         sendCommand('/relay2on');
  //       }
  //     }
  //     if (appliance.appName == 'Socket') {
  //       if (appliance.state) {
  //         sendCommand('/relay3off');
  //       } else {
  //         sendCommand('/relay3on');
  //       }
  //     }
  //     print(widget.appliance.appName);
  //     print(widget.appliance.state);
  //   });
  // }

  // ...

  void _performTask() {
    print('Task performed at $_selectedTime for ${widget.appliance.appName}');
    setState(() {
      appliance.state = !appliance.state; // Toggle the state
    });

    if (appliance.appName == 'Red Bulb') {
      sendCommand('/relay1${appliance.state ? 'off' : 'on'}');
    } else if (appliance.appName == 'Green Bulb') {
      sendCommand('/relay2${appliance.state ? 'off' : 'on'}');
    } else if (appliance.appName == 'Socket') {
      sendCommand('/relay3${appliance.state ? 'off' : 'on'}');
    }

    print(widget.appliance.appName);
    print(widget.appliance.state);
  }

// ...

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer.cancel(); // Cancel the timer when the widget is disposed
    _timeController.dispose(); // Dispose the controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Padding(padding: EdgeInsets.only(left: 16, top: 16, bottom: 16)),
        Text(
          widget.appliance.appName,
          style: const TextStyle(color: Colors.white, fontSize: 20),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Column(
            children: [
              Container(
                width: 150,
                alignment: Alignment.center,
                child: TextField(
                  style: const TextStyle(color: Colors.white),
                  controller: _timeController,
                  readOnly: true,
                  onTap: () async {
                    TimeOfDay? picked = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.fromDateTime(_selectedTime),
                    );
                    if (picked != null) {
                      setState(() {
                        _selectedTime = DateTime(
                          _selectedTime.year,
                          _selectedTime.month,
                          _selectedTime.day,
                          picked.hour,
                          picked.minute,
                        );
                        _timeController.text = _formatDateTime(_selectedTime);
                      });
                    }
                  },
                  decoration: const InputDecoration(
                    labelText: 'Select Time',
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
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
