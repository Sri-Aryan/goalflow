import 'package:flutter/material.dart';

class WeeklyReflectionScreen extends StatelessWidget {
  const WeeklyReflectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weekly Reflection')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('This Week', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          Card(
            elevation: 0,
            color: Theme.of(context).colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _statRow('Goals worked on', '2'),
                  const Divider(),
                  _statRow('Actions completed', '8'),
                  const Divider(),
                  _statRow('Actions missed', '1'),
                  const Divider(),
                  _statRow('Strongest area', 'Health'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          const Text('Reflection (Optional)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildTextField(context, 'What went well this week?'),
          const SizedBox(height: 16),
          _buildTextField(context, 'What made things difficult?'),
          const SizedBox(height: 16),
          _buildTextField(context, 'What would you like to improve next week?'),
          const SizedBox(height: 32),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Save Reflection'),
          )
        ],
      ),
    );
  }

  Widget _statRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildTextField(BuildContext context, String hint) {
    return TextField(
      maxLines: 2,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
