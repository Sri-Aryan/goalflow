import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

import '../../actions/data/action_repository.dart';
import '../../actions/domain/action_item.dart';

final scheduleActionsProvider = FutureProvider.autoDispose<List<ActionItem>>((ref) async {
  return ref.watch(actionRepositoryProvider).getAllActions();
});

class ScheduleScreen extends ConsumerStatefulWidget {
  const ScheduleScreen({super.key});

  @override
  ConsumerState<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends ConsumerState<ScheduleScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final actionsAsync = ref.watch(scheduleActionsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Schedule & Calendar')),
      body: actionsAsync.when(
        data: (actions) {
          // Group actions by date
          final Map<DateTime, List<ActionItem>> actionsByDate = {};
          for (final action in actions) {
            final date = action.dueDate ?? action.completedAt;
            if (date != null) {
              final normalized = DateTime(date.year, date.month, date.day);
              actionsByDate.putIfAbsent(normalized, () => []).add(action);
            }
          }

          final selectedDayNormalized = _selectedDay != null 
              ? DateTime(_selectedDay!.year, _selectedDay!.month, _selectedDay!.day) 
              : null;
          final selectedActions = actionsByDate[selectedDayNormalized] ?? [];

          return Column(
            children: [
              TableCalendar(
                firstDay: DateTime.utc(2020, 10, 16),
                lastDay: DateTime.utc(2030, 3, 14),
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) {
                  return isSameDay(_selectedDay, day);
                },
                onDaySelected: (selectedDay, focusedDay) {
                  if (!isSameDay(_selectedDay, selectedDay)) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  }
                },
                eventLoader: (day) {
                  final normalized = DateTime(day.year, day.month, day.day);
                  return actionsByDate[normalized] ?? [];
                },
                calendarStyle: CalendarStyle(
                  todayDecoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  selectedDecoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    shape: BoxShape.circle,
                  ),
                  markerDecoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Divider(),
              Expanded(
                child: selectedActions.isEmpty
                    ? Center(
                        child: Text(
                          'No actions on ${DateFormat.yMMMd().format(_selectedDay ?? _focusedDay)}',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: selectedActions.length,
                        itemBuilder: (context, index) {
                          final action = selectedActions[index];
                          return Card(
                            elevation: 0,
                            color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                            margin: const EdgeInsets.only(bottom: 8),
                            child: ListTile(
                              leading: Icon(
                                action.status == 'completed' ? Icons.check_circle : 
                                action.status == 'missed' ? Icons.cancel : Icons.circle_outlined,
                                color: action.status == 'completed' ? Colors.green :
                                       action.status == 'missed' ? Colors.red : Colors.grey,
                              ),
                              title: Text(
                                action.title,
                                style: TextStyle(
                                  decoration: action.status == 'completed' ? TextDecoration.lineThrough : null,
                                ),
                              ),
                              subtitle: Text('Status: ${action.status.toUpperCase()}'),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
