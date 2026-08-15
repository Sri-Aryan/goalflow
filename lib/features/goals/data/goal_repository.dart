import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import '../../../core/data/local_db.dart';
import '../domain/goal.dart';

final goalRepositoryProvider = Provider<GoalRepository>((ref) {
  final isar = ref.watch(localDbProvider);
  return GoalRepository(isar);
});

class GoalRepository {
  final Isar _isar;

  GoalRepository(this._isar);

  Future<void> saveGoal(Goal goal) async {
    await _isar.writeTxn(() async {
      await _isar.goals.put(goal);
    });
  }

  Future<Goal?> getGoalById(int id) async {
    return await _isar.goals.get(id);
  }

  Future<List<Goal>> getAllGoals() async {
    return await _isar.goals.where().findAll();
  }
}
