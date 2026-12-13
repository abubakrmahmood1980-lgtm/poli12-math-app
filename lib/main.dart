import 'package:flutter/material.dart';
import 'data/repositories/curriculum_repository.dart';
import 'data/repositories/progress_repository.dart';
import 'data/services/local_storage_service.dart';
import 'ui/core/theme/app_theme.dart';
import 'ui/features/shell/app_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = LocalStorageService();
  final progress = ProgressRepository(storage);
  await progress.load();

  runApp(
    Poli12MathApp(
      curriculum: const OfflineCurriculumRepository(),
      progress: progress,
    ),
  );
}

class Poli12MathApp extends StatelessWidget {
  const Poli12MathApp({
    super.key,
    required this.curriculum,
    required this.progress,
  });

  final OfflineCurriculumRepository curriculum;
  final ProgressRepository progress;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: progress,
      builder: (context, _) {
        return MaterialApp(
          title: 'بیرکاری پۆلی ١٢ زانستی',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme(),
          darkTheme: AppTheme.darkTheme(),
          themeMode: progress.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          builder: (context, child) {
            final mq = MediaQuery.of(context);
            return Directionality(
              textDirection: TextDirection.rtl,
              child: MediaQuery(
                data: mq.copyWith(
                  textScaler: TextScaler.linear(progress.fontScale),
                ),
                child: child ?? const SizedBox.shrink(),
              ),
            );
          },
          home: AppShell(
            curriculum: curriculum,
            progress: progress,
          ),
        );
      },
    );
  }
}
