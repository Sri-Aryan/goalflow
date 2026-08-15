import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../domain/goal.dart';
import '../data/goal_repository.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../core/theme/app_theme.dart';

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
  
  // Routine configuration
  String _routineType = 'frequency'; // 'frequency' or 'days'
  double _frequency = 3;
  final List<String> _selectedDays = [];
  int _targetDuration = 30; // minutes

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
        ..routine = (Routine()
          ..routineType = _routineType
          ..frequencyPerWeek = _routineType == 'frequency' ? _frequency.toInt() : null
          ..preferredDays = _routineType == 'days' ? _selectedDays : null
          ..preferredTime = _preferredTime
          ..targetDurationMinutes = _targetDuration
        );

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
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24.0),
          children: [
            _buildSectionHeader('Basics'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    TextFormField(
                      controller: _titleController,
                      decoration: const InputDecoration(labelText: 'Goal Title (e.g. Learn Spanish)'),
                      validator: (val) => val == null || val.isEmpty ? 'Please enter a title' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _descController,
                      maxLines: 3,
                      decoration: const InputDecoration(labelText: 'Description / Why it matters'),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            _buildSectionHeader('Details'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: _category,
                      decoration: const InputDecoration(labelText: 'Category'),
                      items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                      onChanged: (val) => setState(() => _category = val!),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: _priority,
                      decoration: const InputDecoration(labelText: 'Priority'),
                      items: _priorities.map((p) => DropdownMenuItem(value: p, child: Text(p.toUpperCase()))).toList(),
                      onChanged: (val) => setState(() => _priority = val!),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            _buildSectionHeader('Timeline'),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  children: [
                    ListTile(
                      title: const Text('Start Date'),
                      subtitle: Text('${_startDate.toLocal()}'.split(' ')[0]),
                      trailing: const Icon(Icons.calendar_today, color: AppTheme.primary),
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
                    const Divider(height: 1),
                    ListTile(
                      title: const Text('Target Date (Optional)'),
                      subtitle: Text(_targetDate == null ? 'None' : '${_targetDate!.toLocal()}'.split(' ')[0]),
                      trailing: const Icon(Icons.calendar_today, color: AppTheme.primary),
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
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            _buildSectionHeader('Routine'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'frequency', label: Text('Frequency')),
                        ButtonSegment(value: 'days', label: Text('Specific Days')),
                      ],
                      selected: {_routineType},
                      onSelectionChanged: (Set<String> newSelection) {
                        setState(() => _routineType = newSelection.first);
                      },
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.resolveWith((states) {
                          if (states.contains(WidgetState.selected)) {
                            return AppTheme.primary.withValues(alpha: 0.1);
                          }
                          return AppTheme.surface;
                        }),
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (_routineType == 'frequency') ...[
                      Text('Frequency: ${_frequency.toInt()} times per week', style: Theme.of(context).textTheme.bodyLarge),
                      Slider(
                        value: _frequency,
                        min: 1,
                        max: 7,
                        divisions: 6,
                        activeColor: AppTheme.primary,
                        inactiveColor: AppTheme.primary.withValues(alpha: 0.2),
                        onChanged: (val) => setState(() => _frequency = val),
                      ),
                    ] else ...[
                      Text('Select Days:', style: Theme.of(context).textTheme.bodyLarge),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'].map((day) {
                          final isSelected = _selectedDays.contains(day);
                          return FilterChip(
                            label: Text(day),
                            selected: isSelected,
                            onSelected: (selected) {
                              setState(() {
                                if (selected) {
                                  _selectedDays.add(day);
                                } else {
                                  _selectedDays.remove(day);
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ],
                    const SizedBox(height: 24),
                    DropdownButtonFormField<String>(
                      initialValue: _preferredTime,
                      decoration: const InputDecoration(labelText: 'Preferred Time'),
                      items: ['Morning', 'Afternoon', 'Evening', 'Night', 'Anytime']
                          .map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                      onChanged: (val) => setState(() => _preferredTime = val!),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<int>(
                      initialValue: _targetDuration,
                      decoration: const InputDecoration(labelText: 'Target Duration'),
                      items: [15, 30, 45, 60, 90, 120]
                          .map((m) => DropdownMenuItem(value: m, child: Text('$m minutes'))).toList(),
                      onChanged: (val) => setState(() => _targetDuration = val!),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 48),
            GradientButton(
              onPressed: _saveGoal,
              child: const Text('Create Goal'),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0, left: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }
}
