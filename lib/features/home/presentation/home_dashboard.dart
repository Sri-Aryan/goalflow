import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../goals/data/goal_repository.dart';
import '../../goals/domain/goal.dart';
import '../../actions/data/action_repository.dart';
import '../../actions/domain/action_item.dart';
import '../../goals/application/progress_service.dart';
import '../../../core/widgets/gradient_background.dart';
import '../../../core/theme/app_theme.dart';

final goalsProvider = FutureProvider.autoDispose<List<Goal>>((ref) async {
  return ref.watch(goalRepositoryProvider).getAllGoals();
});

final allActionsProvider = FutureProvider.autoDispose<List<ActionItem>>((ref) async {
  return ref.watch(actionRepositoryProvider).getAllActions();
});

final userProfileProvider = FutureProvider.autoDispose<String>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('userName') ?? 'Friend';
});

class HomeDashboard extends ConsumerWidget {
  const HomeDashboard({super.key});

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Ahead': return Colors.blue;
      case 'On Track': return Colors.green;
      case 'Needs Attention': return Colors.orange;
      case 'Behind': return Colors.red;
      case 'Completed': return Colors.purple;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goalsAsync = ref.watch(goalsProvider);
    final actionsAsync = ref.watch(allActionsProvider);
    final userAsync = ref.watch(userProfileProvider);
    final progressService = ref.watch(progressServiceProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: userAsync.when(
          data: (name) => Text('${_getGreeting()}!', style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
          loading: () => const Text('My Dashboard', style: TextStyle(color: Colors.black)),
          error: (error, stackTrace) => const Text('My Dashboard', style: TextStyle(color: Colors.black)),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.settings), onPressed: () => context.push('/settings')),
          IconButton(icon: const Icon(Icons.calendar_today), onPressed: () => context.push('/schedule')),
          IconButton(icon: const Icon(Icons.book), onPressed: () => context.push('/reflection')),
        ],
      ),
      body: GradientBackground(
        child: goalsAsync.when(
        data: (goals) {
          if (goals.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.flag_outlined, size: 64, color: AppTheme.primary),
                  const SizedBox(height: 16),
                  Text('No goals yet.', style: TextStyle(fontSize: 18, color: AppTheme.textSecondary)),
                  const SizedBox(height: 8),
                  Text('Tap + to create your first goal.', style: TextStyle(color: AppTheme.textSecondary)),
                ],
              ),
            );
          }

          final allActions = actionsAsync.value ?? [];
          final consistency = progressService.calculateConsistency(allActions);

          // Get Today's actions (dummy logic: any active action for now if due date is today, or just top 3 active)
          final todaysActions = allActions.where((a) => a.status != 'completed' && a.status != 'missed').take(3).toList();

          return ListView(
            padding: EdgeInsets.only(
              top: MediaQuery.paddingOf(context).top + kToolbarHeight + 16,
              left: 16,
              right: 16,
              bottom: 16,
            ),
            children: [
              // Progress Summary
              Card(
                color: Theme.of(context).colorScheme.primaryContainer,
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('30-Day Consistency', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          Text('Keep it up!', style: TextStyle(color: Theme.of(context).colorScheme.onPrimaryContainer)),
                        ],
                      ),
                      Text('$consistency%', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              
              // Today's Actions
              Text('Today\'s Focus', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.grey, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              if (todaysActions.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('No actions scheduled for today. You can relax!',style: TextStyle(color: Colors.grey),),
                )
              else
                ...todaysActions.map((a) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.circle_outlined),
                    title: Text(a.title),
                    subtitle: Text(a.priority.toUpperCase()),
                  ),
                )),
              
              const SizedBox(height: 24),
              
              // Active Goals
              Text('Active Goals', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.grey, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ...goals.map((goal) {
                final goalActions = allActions.where((a) => a.goalId == goal.id).toList();
                final status = progressService.calculateGoalStatus(goal, goalActions);
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    title: Text(goal.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: _getStatusColor(status).withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(status, style: TextStyle(color: _getStatusColor(status), fontWeight: FontWeight.bold, fontSize: 12)),
                          ),
                          const SizedBox(width: 8),
                          Text(goal.category, style: TextStyle(color: Theme.of(context).colorScheme.primary)),
                        ],
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push('/goal/${goal.id}'),
                  ),
                );
              }),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/create-goal').then((_) {
          ref.invalidate(goalsProvider);
        }),
        icon: const Icon(Icons.add),
        label: const Text('Add Goal'),
      ),
    );
  }
}
