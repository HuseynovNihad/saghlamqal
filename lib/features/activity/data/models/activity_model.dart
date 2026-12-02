class ActivityModel {
  final String id;
  final DateTime date;
  final int steps;
  final double? distanceMeters;
  final double? activeCalories;
  final String source;
  final bool? isDistanceEstimated;
  final bool? isCaloriesEstimated;
  final bool? calorieEstimateUsesDefaultWeight;
  final DateTime? lastSyncedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ActivityModel({
    required this.id,
    required this.date,
    required this.steps,
    required this.distanceMeters,
    required this.activeCalories,
    required this.source,
    this.isDistanceEstimated,
    this.isCaloriesEstimated,
    this.calorieEstimateUsesDefaultWeight,
    this.lastSyncedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory ActivityModel.fromJson(Map<String, dynamic> json) {
    return ActivityModel(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      steps: (json['steps'] as num).toInt(),
      distanceMeters: (json['distanceMeters'] as num?)?.toDouble(),
      activeCalories: (json['activeCalories'] as num?)?.toDouble(),
      source: json['source'] as String,
      isDistanceEstimated: json['isDistanceEstimated'] as bool?,
      isCaloriesEstimated: json['isCaloriesEstimated'] as bool?,
      calorieEstimateUsesDefaultWeight:
          json['calorieEstimateUsesDefaultWeight'] as bool?,
      lastSyncedAt: _parseDate(json['lastSyncedAt']),
      createdAt: _parseDate(json['createdAt']),
      updatedAt: _parseDate(json['updatedAt']),
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    return DateTime.parse(value as String);
  }
}
