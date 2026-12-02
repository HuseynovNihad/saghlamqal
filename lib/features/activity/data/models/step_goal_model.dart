class StepGoalModel {
  final int recommendedStepGoal;
  final int? customStepGoal;
  final int effectiveStepGoal;

  const StepGoalModel({
    required this.recommendedStepGoal,
    required this.customStepGoal,
    required this.effectiveStepGoal,
  });

  factory StepGoalModel.fromJson(Map<String, dynamic> json) {
    return StepGoalModel(
      recommendedStepGoal: (json['recommendedStepGoal'] as num).toInt(),
      customStepGoal: (json['customStepGoal'] as num?)?.toInt(),
      effectiveStepGoal: (json['effectiveStepGoal'] as num).toInt(),
    );
  }
}
