import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../domain/goal.dart';
import '../data/goal_repository.dart';

class CreateGoalScreen extends ConsumerStatefulWidget {
  const CreateGoalScreen({super.key});

  @override
  ConsumerState<CreateGoalScreen> createState() => _CreateGoalScreenState();
}

class _CreateGoalScreenState extends ConsumerState<CreateGoalScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  
  String _category = 'Health';
  final List<String> _categories = [
    'Health', 'Learning', 'Career', 'Personal', 
    'Finance', 'Relationships', 'Productivity', 'Custom'
  ];
  
  String _priority = 'medium';
  final List<String> _priorities = ['low', 'medium', 'high'];
  
  DateTime _startDate = DateTime.now();
  DateTime? _targetDate;
  
  String _preferredTime = 'Anytime';
  double _frequency = 3;

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _saveGoal() async {
    if (_formKey.currentState!.validate()) {
      final newGoal = Goal()
        ..title = _titleController.text.trim()
        ..description = _descController.text.trim()
        ..category = _category
        ..priority = _priority
        ..startDate = _startDate
        ..targetDate = _targetDate
        ..status = 'active'
        ..progress = 0.0
        ..preferredTime = _preferredTime
        ..frequency = _frequency.toInt().toString();

      await ref.read(goalRepositoryProvider).saveGoal(newGoal);
      
      if (mounted) {
        context.pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create New Goal'),
        actions: [
          TextButton(
            onPressed: _saveGoal,
            child: const Text('Save', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24.0),
          children: [
            _buildSectionHeader('Basics'),
            TextFormField(
              controller: _titleController,
              decoration: _inputDecoration('Goal Title (e.g. Learn Spanish)'),
              validator: (val) => val == null || val.isEmpty ? 'Please enter a title' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descController,
              maxLines: 3,
              decoration: _inputDecoration('Description / Why it matters'),
            ),
            
            const SizedBox(height: 32),
            _buildSectionHeader('Details'),
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: _inputDecoration('Category'),
              items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (val) => setState(() => _category = val!),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _priority,
              decoration: _inputDecoration('Priority'),
              items: _priorities.map((p) => DropdownMenuItem(value: p, child: Text(p.toUpperCase()))).toList(),
              onChanged: (val) => setState(() => _priority = val!),
            ),
            
            const SizedBox(height: 32),
            _buildSectionHeader('Timeline'),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Start Date'),
              subtitle: Text('${_startDate.toLocal()}'.split(' ')[0]),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: _startDate,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (date != null) setState(() => _startDate = date);
              },
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Target Date (Optional)'),
              subtitle: Text(_targetDate == null ? 'None' : '${_targetDate!.toLocal()}'.split(' ')[0]),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: _targetDate ?? DateTime.now().add(const Duration(days: 30)),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2100),
                );
                if (date != null) setState(() => _targetDate = date);
              },
            ),
            
            const SizedBox(height: 32),
            _buildSectionHeader('Routine'),
            DropdownButtonFormField<String>(
              initialValue: _preferredTime,
              decoration: _inputDecoration('Preferred Time'),
              items: ['Morning', 'Afternoon', 'Evening', 'Night', 'Anytime']
                  .map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
              onChanged: (val) => setState(() => _preferredTime = val!),
            ),
            const SizedBox(height: 16),
            Text('Frequency: ${_frequency.toInt()} times per week', style: const TextStyle(fontSize: 16)),
            Slider(
              value: _frequency,
              min: 1,
              max: 7,
              divisions: 6,
              onChanged: (val) => setState(() => _frequency = val),
            ),
            const SizedBox(height: 48),
            FilledButton(
              onPressed: _saveGoal,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text('Create Goal', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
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
