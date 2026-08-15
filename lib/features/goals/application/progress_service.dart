import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/goal.dart';
import '../../actions/domain/action_item.dart';

final progressServiceProvider = Provider((ref) => ProgressService());

class ProgressService {
  String calculateGoalStatus(Goal goal, List<ActionItem> actions) {
    if (goal.status == 'completed') return 'Completed';

    if (actions.isEmpty) {
      return 'Needs Attention'; // No actionable steps created yet
    }

    final completedCount = actions.where((a) => a.status == 'completed').length;
    final missedCount = actions.where((a) => a.status == 'missed').length;

    // If there is a routine, we can calculate expected progress
    if (goal.routine != null) {
      final routine = goal.routine!;
      final weeksElapsed = DateTime.now().difference(goal.startDate).inDays / 7.0;
      
      double expected = 0;
      if (routine.routineType == 'frequency' && routine.frequencyPerWeek != null) {
        expected = weeksElapsed * routine.frequencyPerWeek!;
      } else if (routine.routineType == 'days' && routine.preferredDays != null) {
        expected = weeksElapsed * routine.preferredDays!.length;
      }

      if (expected > 0) {
        if (completedCount >= expected + 1) return 'Ahead';
        if (completedCount >= expected * 0.8) return 'On Track';
        if (completedCount >= expected * 0.4) return 'Behind';
        return 'Needs Attention';
      }
    }

    // Fallback: simple ratio against total actions if targetDate exists
    if (goal.targetDate != null) {
      final totalDays = goal.targetDate!.difference(goal.startDate).inDays;
      final daysElapsed = DateTime.now().difference(goal.startDate).inDays;
      if (totalDays > 0) {
        final expectedRatio = daysElapsed / totalDays;
        final actualRatio = completedCount / actions.length;

        if (actualRatio >= expectedRatio + 0.1) return 'Ahead';
        if (actualRatio >= expectedRatio - 0.1) return 'On Track';
        if (actualRatio >= expectedRatio - 0.3) return 'Behind';
        return 'Needs Attention';
      }
    }

    // Fallback 2: if missed > completed
    if (missedCount > completedCount) return 'Needs Attention';
    if (completedCount > 0) return 'On Track';

    return 'On Track';
  }

  int calculateConsistency(List<ActionItem> allActions) {
    // A simple consistency score: percentage of completed vs (completed + missed) in last 30 days
    final thirtyDaysAgo = DateTime.now().subtract(const Duration(days: 30));
    final recentActions = allActions.where((a) {
      if (a.completedAt != null) return a.completedAt!.isAfter(thirtyDaysAgo);
      if (a.dueDate != null) return a.dueDate!.isAfter(thirtyDaysAgo) && a.dueDate!.isBefore(DateTime.now());
      return false;
    }).toList();

    if (recentActions.isEmpty) return 0;

    final completed = recentActions.where((a) => a.status == 'completed').length;
    return ((completed / recentActions.length) * 100).toInt();
  }
}
