import '../../domain/entities/activity_entity.dart';
import '../models/activity_model.dart';

extension ActivityMapper on ActivityModel {
  ActivityEntity toEntity() {
    return ActivityEntity(
      id: id,
      date: date,
      steps: steps,
      distanceMeters: distanceMeters,
      activeCalories: activeCalories,
      source: source,
      lastSyncedAt: lastSyncedAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
      isDistanceEstimated: isDistanceEstimated,
      isCaloriesEstimated: isCaloriesEstimated,
      calorieEstimateUsesDefaultWeight: calorieEstimateUsesDefaultWeight,
    );
  }
}
