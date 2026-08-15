import 'package:isar/isar.dart';

part 'action_item.g.dart';

@collection
class ActionItem {
  Id id = Isar.autoIncrement;

  late String title;
  String? description;
  
  late int goalId;
  int? milestoneId;
  
  DateTime? dueDate;
  String? preferredTime;
  int? estimatedDurationMinutes;
  
  late String priority; // 'low', 'medium', 'high'
  late String status; // 'upcoming', 'in_progress', 'completed', 'missed', 'skipped'
  DateTime? completedAt;
}
