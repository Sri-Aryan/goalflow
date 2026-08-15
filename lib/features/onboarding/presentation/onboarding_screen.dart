import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  final int _totalPages = 4;

  // Data to collect
  final _nameController = TextEditingController();
  final _goalController = TextEditingController();
  
  String? _mainObjective;
  String? _timeframe;
  final List<String> _preferredDays = [];
  String? _preferredSchedule;
  double _frequency = 3;
  String? _progressStyle;

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    _goalController.dispose();
    super.dispose();
  }

  void _nextPage() {
    // Validate current page before moving next
    if (_currentIndex == 0 && _nameController.text.trim().isEmpty) {
      _showError('Please enter your name');
      return;
    }
    if (_currentIndex == 0 && _mainObjective == null) {
      _showError('Please select a main objective');
      return;
    }
    if (_currentIndex == 1 && _goalController.text.trim().isEmpty) {
      _showError('Please define a specific goal');
      return;
    }

    if (_currentIndex < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    } else {
      _completeOnboarding();
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating),
    );
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('has_completed_onboarding', true);
    await prefs.setString('user_name', _nameController.text.trim());
    await prefs.setString('main_objective', _mainObjective ?? '');
    await prefs.setString('primary_goal', _goalController.text.trim());
    
    if (mounted) {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            _buildProgressBar(),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                children: [
                  _buildPage1Welcome(),
                  _buildPage2TheGoal(),
                  _buildPage3Routine(),
                  _buildPage4Style(),
                ],
              ),
            ),
            _buildBottomControls(),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Row(
        children: List.generate(_totalPages, (index) {
          return Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              height: 6,
              decoration: BoxDecoration(
                color: index <= _currentIndex 
                  ? Theme.of(context).colorScheme.primary 
                  : Theme.of(context).colorScheme.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildBottomControls() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (_currentIndex > 0)
            TextButton(
              onPressed: () {
                _pageController.previousPage(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOutCubic,
                );
              },
              child: const Text('Back', style: TextStyle(fontSize: 16)),
            )
          else
            const SizedBox(width: 64),
            
          FilledButton(
            onPressed: _nextPage,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              _currentIndex == _totalPages - 1 ? 'Get Started' : 'Continue',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // --- PAGES ---

  Widget _buildPage1Welcome() {
    return _FadeInPage(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Let\'s get to know you.',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),
            _buildLabel('What should we call you?'),
            TextField(
              controller: _nameController,
              decoration: _inputDecoration('Your preferred name'),
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 48),
            _buildLabel('What is your main objective right now?'),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                'Health & Fitness',
                'Career & Business',
                'Learning & Skills',
                'Personal Finance',
                'Mental Wellbeing',
                'Relationships'
              ].map((obj) => ChoiceChip(
                label: Text(obj),
                selected: _mainObjective == obj,
                onSelected: (selected) {
                  setState(() => _mainObjective = selected ? obj : null);
                },
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              )).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage2TheGoal() {
    return _FadeInPage(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Set your intention.',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),
            _buildLabel('What is one specific goal you have?'),
            TextField(
              controller: _goalController,
              maxLines: 2,
              decoration: _inputDecoration('e.g., Run 5km without stopping, Read 12 books, Learn basic Spanish'),
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 48),
            _buildLabel('What is your timeframe for this?'),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                '1 Month', '3 Months', '6 Months', '1 Year', 'No deadline'
              ].map((time) => ChoiceChip(
                label: Text(time),
                selected: _timeframe == time,
                onSelected: (selected) {
                  setState(() => _timeframe = selected ? time : null);
                },
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              )).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage3Routine() {
    final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final fullDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return _FadeInPage(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Design your routine.',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),
            _buildLabel('Preferred time of day'),
            Row(
              children: [
                _buildScheduleCard('Morning', Icons.wb_sunny_outlined),
                const SizedBox(width: 12),
                _buildScheduleCard('Afternoon', Icons.wb_cloudy_outlined),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildScheduleCard('Evening', Icons.nights_stay_outlined),
                const SizedBox(width: 12),
                _buildScheduleCard('Anytime', Icons.access_time),
              ],
            ),
            const SizedBox(height: 48),
            _buildLabel('Preferred working days'),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(7, (index) {
                final isSelected = _preferredDays.contains(fullDays[index]);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        _preferredDays.remove(fullDays[index]);
                      } else {
                        _preferredDays.add(fullDays[index]);
                      }
                    });
                  },
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: isSelected 
                      ? Theme.of(context).colorScheme.primary 
                      : Theme.of(context).colorScheme.surfaceContainerHighest,
                    child: Text(
                      days[index],
                      style: TextStyle(
                        color: isSelected 
                          ? Theme.of(context).colorScheme.onPrimary 
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 48),
            _buildLabel('Frequency: ${_frequency.toInt()} times per week'),
            Slider(
              value: _frequency,
              min: 1,
              max: 7,
              divisions: 6,
              onChanged: (val) {
                setState(() => _frequency = val);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage4Style() {
    return _FadeInPage(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'How you work best.',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),
            _buildLabel('Preferred progress style'),
            _buildStyleCard('Data Driven', 'Strict metrics, charts, and streaks', Icons.bar_chart),
            const SizedBox(height: 12),
            _buildStyleCard('Gentle Guidance', 'Soft reminders and flexible tracking', Icons.spa),
            const SizedBox(height: 12),
            _buildStyleCard('Action Oriented', 'Just give me my daily to-do list', Icons.check_circle_outline),
          ],
        ),
      ),
    );
  }

  // --- HELPERS ---

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.3),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.all(20),
    );
  }

  Widget _buildScheduleCard(String title, IconData icon) {
    final isSelected = _preferredSchedule == title;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _preferredSchedule = title),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: isSelected 
              ? Theme.of(context).colorScheme.primaryContainer 
              : Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.3),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected 
                ? Theme.of(context).colorScheme.primary 
                : Colors.transparent,
              width: 2,
            ),
          ),
          child: Column(
            children: [
              Icon(icon, color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey),
              const SizedBox(height: 8),
              Text(
                title, 
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStyleCard(String title, String subtitle, IconData icon) {
    final isSelected = _progressStyle == title;
    return GestureDetector(
      onTap: () => setState(() => _progressStyle = title),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected 
            ? Theme.of(context).colorScheme.primaryContainer 
            : Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.3),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected 
              ? Theme.of(context).colorScheme.primary 
              : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey, size: 32),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FadeInPage extends StatefulWidget {
  final Widget child;
  const _FadeInPage({required this.child});

  @override
  State<_FadeInPage> createState() => _FadeInPageState();
}

class _FadeInPageState extends State<_FadeInPage> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _anim, child: widget.child);
  }
}
