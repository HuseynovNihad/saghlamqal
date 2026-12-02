class StepGoalEntity {
  final int recommendedStepGoal;
  final int? customStepGoal;
  final int effectiveStepGoal;

  const StepGoalEntity({
    required this.recommendedStepGoal,
    required this.customStepGoal,
    required this.effectiveStepGoal,
  });

  double progressFor(int steps) {
    if (effectiveStepGoal <= 0) return 0;

    return (steps / effectiveStepGoal).clamp(0.0, 1.0).toDouble();
  }

  int remainingSteps(int steps) {
    final remaining = effectiveStepGoal - steps;
    return remaining > 0 ? remaining : 0;
  }

  bool isCompleted(int steps) {
    return effectiveStepGoal > 0 && steps >= effectiveStepGoal;
  }

  int progressPercentage(int steps) {
    return (progressFor(steps) * 100).round();
  }
}
