import 'package:isar/isar.dart';

part 'reflection.g.dart';

@collection
class Reflection {
  Id id = Isar.autoIncrement;

  late DateTime weekStartDate;

  String? wentWell;
  String? madeDifficult;
  String? improveNext;

  // Snapshot stats for the week
  late int goalsWorkedOn;
  late int actionsCompleted;
  late int actionsMissed;
}
