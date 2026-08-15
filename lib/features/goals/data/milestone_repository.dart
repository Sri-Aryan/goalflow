import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import '../../../core/data/local_db.dart';
import '../domain/milestone.dart';

final milestoneRepositoryProvider = Provider<MilestoneRepository>((ref) {
  final isar = ref.watch(localDbProvider);
  return MilestoneRepository(isar);
});

class MilestoneRepository {
  final Isar _isar;

  MilestoneRepository(this._isar);

  Future<void> saveMilestone(Milestone milestone) async {
    await _isar.writeTxn(() async {
      await _isar.milestones.put(milestone);
    });
  }

  Future<List<Milestone>> getMilestonesForGoal(int goalId) async {
    return await _isar.milestones.filter().goalIdEqualTo(goalId).findAll();
  }
}
