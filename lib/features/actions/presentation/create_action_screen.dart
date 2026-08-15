import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../domain/action_item.dart';
import '../data/action_repository.dart';
import '../../goals/data/milestone_repository.dart';
import '../../goals/domain/milestone.dart';

class CreateActionScreen extends ConsumerStatefulWidget {
  final int goalId;
  const CreateActionScreen({super.key, required this.goalId});

  @override
  ConsumerState<CreateActionScreen> createState() => _CreateActionScreenState();
}

class _CreateActionScreenState extends ConsumerState<CreateActionScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  
  String _priority = 'medium';
  int? _milestoneId;
  
  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _save() async {
    if (_titleController.text.isNotEmpty) {
      final action = ActionItem()
        ..title = _titleController.text.trim()
        ..description = _descController.text.trim()
        ..goalId = widget.goalId
        ..milestoneId = _milestoneId
        ..priority = _priority
        ..status = 'upcoming';
        
      await ref.read(actionRepositoryProvider).saveAction(action);
      if (mounted) context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final milestonesAsync = ref.read(milestoneRepositoryProvider).getMilestonesForGoal(widget.goalId);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Action'),
        actions: [
          TextButton(onPressed: _save, child: const Text('Save', style: TextStyle(fontWeight: FontWeight.bold))),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          TextField(
            controller: _titleController,
            decoration: _inputDecoration('Action Title'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _descController,
            decoration: _inputDecoration('Description'),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: _priority,
            decoration: _inputDecoration('Priority'),
            items: ['low', 'medium', 'high'].map((p) => DropdownMenuItem(value: p, child: Text(p.toUpperCase()))).toList(),
            onChanged: (val) => setState(() => _priority = val!),
          ),
          const SizedBox(height: 16),
          FutureBuilder<List<Milestone>>(
            future: milestonesAsync,
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data!.isEmpty) return const SizedBox.shrink();
              return DropdownButtonFormField<int?>(
                initialValue: _milestoneId,
                decoration: _inputDecoration('Link to Milestone (Optional)'),
                items: [
                  const DropdownMenuItem<int?>(value: null, child: Text('None')),
                  ...snapshot.data!.map((m) => DropdownMenuItem(value: m.id, child: Text(m.title)))
                ],
                onChanged: (val) => setState(() => _milestoneId = val),
              );
            },
          ),
          const SizedBox(height: 48),
          FilledButton(
            onPressed: _save,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            child: const Text('Create Action', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }
}
