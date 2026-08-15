import 'package:isar/isar.dart';

part 'milestone.g.dart';

@collection
class Milestone {
  Id id = Isar.autoIncrement;

  late String title;
  late int goalId;
  
  late String status; // 'upcoming', 'in_progress', 'completed'
}
