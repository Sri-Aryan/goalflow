import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/goals/domain/goal.dart';
import '../../features/goals/domain/milestone.dart';
import '../../features/actions/domain/action_item.dart';

final localDbProvider = Provider<Isar>((ref) {
  throw UnimplementedError('localDbProvider must be overridden in main');
});

class LocalDb {
  static Future<Isar> init() async {
    final dir = await getApplicationSupportDirectory();
    final isar = await Isar.open(
      [GoalSchema, MilestoneSchema, ActionItemSchema],
      directory: dir.path,
    );
    return isar;
  }
}
