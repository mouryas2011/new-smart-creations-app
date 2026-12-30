class DailyContentModel {
  String thoughtOfTheDay;
  String thoughtOfTheDayHi;
  String offerTitle;
  int discountPercent;
  DateTime updatedAt;

  DailyContentModel({
    required this.thoughtOfTheDay,
    required this.thoughtOfTheDayHi,
    required this.offerTitle,
    required this.discountPercent,
    required this.updatedAt,
  });
}

class AppNotification {
  final String id;
  final String title;
  final String body;
  final String type;
  bool read;
  final DateTime createdAt;

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    this.read = false,
    required this.createdAt,
  });
}

class MeasurementProfile {
  final String id;
  final String label;
  final String bust;
  final String waist;
  final String hip;
  final String shoulder;
  final String sleeve;
  final String length;

  MeasurementProfile({
    required this.id,
    required this.label,
    required this.bust,
    required this.waist,
    required this.hip,
    required this.shoulder,
    required this.sleeve,
    required this.length,
  });

  Map<String, String> toMap() => {
        'Bust': '$bust"',
        'Waist': '$waist"',
        'Hip': '$hip"',
        'Shoulder': '$shoulder"',
        'Sleeve': '$sleeve"',
        'Length': '$length"',
      };
}
