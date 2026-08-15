import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/goal_repository.dart';
import '../data/milestone_repository.dart';
import '../../actions/data/action_repository.dart';
import '../domain/goal.dart';
import '../domain/milestone.dart';
import '../../actions/domain/action_item.dart';
import 'package:go_router/go_router.dart';

final goalDetailsProvider = FutureProvider.family.autoDispose<Goal?, int>((ref, id) async {
  return ref.watch(goalRepositoryProvider).getGoalById(id);
});

final goalMilestonesProvider = FutureProvider.family.autoDispose<List<Milestone>, int>((ref, goalId) async {
  return ref.watch(milestoneRepositoryProvider).getMilestonesForGoal(goalId);
});

final goalActionsProvider = FutureProvider.family.autoDispose<List<ActionItem>, int>((ref, goalId) async {
  return ref.watch(actionRepositoryProvider).getActionsForGoal(goalId);
});

class GoalDetailsScreen extends ConsumerWidget {
  final int goalId;
  const GoalDetailsScreen({super.key, required this.goalId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goalAsync = ref.watch(goalDetailsProvider(goalId));
    final milestonesAsync = ref.watch(goalMilestonesProvider(goalId));
    final actionsAsync = ref.watch(goalActionsProvider(goalId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Goal Breakdown'),
      ),
      body: goalAsync.when(
        data: (goal) {
          if (goal == null) return const Center(child: Text('Goal not found'));
          
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(goal.title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(goal.description, style: TextStyle(color: Colors.grey.shade600, fontSize: 16)),
              const SizedBox(height: 32),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Milestones', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  TextButton.icon(
                    onPressed: () => _addMilestoneDialog(context, ref, goalId),
                    icon: const Icon(Icons.add),
                    label: const Text('Add'),
                  )
                ],
              ),
              const SizedBox(height: 16),
              milestonesAsync.when(
                data: (milestones) {
                  if (milestones.isEmpty) return const Text('No milestones yet. Break your goal down!');
                  return Column(
                    children: milestones.map((m) => Card(
                      color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.2),
                      elevation: 0,
                      child: ListTile(
                        title: Text(m.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('Status: ${m.status}'),
                      ),
                    )).toList(),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, s) => Text('Error: $e'),
              ),
              
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Actions', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  TextButton.icon(
                    onPressed: () => context.push('/create-action', extra: goalId).then((_) => ref.refresh(goalActionsProvider(goalId))),
                    icon: const Icon(Icons.add),
                    label: const Text('Add'),
                  )
                ],
              ),
              const SizedBox(height: 16),
              actionsAsync.when(
                data: (actions) {
                  if (actions.isEmpty) return const Text('No actions yet. What is the next step?');
                  return Column(
                    children: actions.map((a) => Card(
                      elevation: 0,
                      color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                      child: ListTile(
                        leading: Checkbox(value: a.status == 'completed', onChanged: (v){}),
                        title: Text(a.title, style: TextStyle(decoration: a.status == 'completed' ? TextDecoration.lineThrough : null)),
                        subtitle: Text('Priority: ${a.priority.toUpperCase()}'),
                      ),
                    )).toList(),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, s) => Text('Error: $e'),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
    );
  }

  void _addMilestoneDialog(BuildContext context, WidgetRef ref, int goalId) {
    final ctrl = TextEditingController();
    showDialog(context: context, builder: (ctx) => AlertDialog(
      title: const Text('New Milestone'),
      content: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          hintText: 'e.g. Build basic vocabulary', 
          filled: true,
          fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
        FilledButton(
          onPressed: () async {
            if (ctrl.text.isNotEmpty) {
              final ms = Milestone()
                ..title = ctrl.text.trim()
                ..goalId = goalId
                ..status = 'upcoming';
              await ref.read(milestoneRepositoryProvider).saveMilestone(ms);
              ref.invalidate(goalMilestonesProvider(goalId));
              if (ctx.mounted) Navigator.pop(ctx);
            }
          }, 
          child: const Text('Save'),
        ),
      ],
    ));
  }
}
