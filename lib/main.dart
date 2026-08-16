import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';

import 'core/data/local_db.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final isar = await LocalDb.init();

  runApp(
    ProviderScope(
      overrides: [
        localDbProvider.overrideWithValue(isar),
      ],
      child: const GoalflowApp(),
    ),
  );
}

class GoalflowApp extends ConsumerWidget {
  const GoalflowApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: 'Goalflow',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
