import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import '../../../core/data/local_db.dart';
import '../domain/action_item.dart';

final actionRepositoryProvider = Provider<ActionRepository>((ref) {
  final isar = ref.watch(localDbProvider);
  return ActionRepository(isar);
});

class ActionRepository {
  final Isar _isar;

  ActionRepository(this._isar);

  Future<void> saveAction(ActionItem action) async {
    await _isar.writeTxn(() async {
      await _isar.actionItems.put(action);
    });
  }

  Future<List<ActionItem>> getActionsForGoal(int goalId) async {
    return await _isar.actionItems.filter().goalIdEqualTo(goalId).findAll();
  }
  
  Future<List<ActionItem>> getActionsForMilestone(int milestoneId) async {
    return await _isar.actionItems.filter().milestoneIdEqualTo(milestoneId).findAll();
  }

  Future<List<ActionItem>> getAllActions() async {
    return await _isar.actionItems.where().findAll();
  }
}
