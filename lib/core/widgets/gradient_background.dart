import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.center,
          colors: [
            AppTheme.primaryLight.withValues(alpha: 0.4), // Light green at bottom
            AppTheme.background, // Fades to background color (white) at center
          ],
        ),
      ),
      child: child,
    );
  }
}
