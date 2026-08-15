import 'package:isar/isar.dart';

part 'goal.g.dart';

@collection
class Goal {
  Id id = Isar.autoIncrement;

  late String title;
  late String description;
  late String category;
  late String priority; // 'low', 'medium', 'high'
  
  late DateTime startDate;
  DateTime? targetDate;
  
  late String status; // 'active', 'paused', 'completed'
  
  late double progress; // 0.0 to 1.0

  // Optional personalization
  Routine? routine;
}

@embedded
class Routine {
  String? routineType; // 'frequency' or 'days'
  int? frequencyPerWeek;
  List<String>? preferredDays;
  String? preferredTime;
  int? targetDurationMinutes;
}
