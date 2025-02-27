class Appliance {
  Appliance({
    required this.appName,
    required this.priority,
    required this.state,
    required this.rating,
  });

  final String appName;
  bool state;
  num priority;
  double rating;
}
