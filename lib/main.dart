import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data/repositories/curriculum_repository.dart';
import 'data/repositories/progress_repository.dart';
import 'data/services/device_platform_service.dart';
import 'data/services/local_storage_service.dart';
import 'ui/core/theme/app_theme.dart';
import 'ui/features/shell/app_shell.dart';
import 'ui/tv/tv_app_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = LocalStorageService();
  final progress = ProgressRepository(storage);
  await progress.load();
  final isSmartTv = await DevicePlatformService.detectSmartTv();

  if (isSmartTv) {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  runApp(
    Poli12MathApp(
      curriculum: const OfflineCurriculumRepository(),
      progress: progress,
      isSmartTv: isSmartTv,
    ),
  );
}

class Poli12MathApp extends StatelessWidget {
  const Poli12MathApp({
    super.key,
    required this.curriculum,
    required this.progress,
    this.isSmartTv = false,
  });

  final OfflineCurriculumRepository curriculum;
  final ProgressRepository progress;
  final bool isSmartTv;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: progress,
      builder: (context, _) {
        final app = MaterialApp(
          title: isSmartTv
              ? 'بیرکاری پۆلی ١٢ زانستی — تەلەفزیۆنی زیرەک'
              : 'بیرکاری پۆلی ١٢ زانستی',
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
          home: isSmartTv
              ? TvAppShell(
                  curriculum: curriculum,
                  progress: progress,
                )
              : AppShell(
                  curriculum: curriculum,
                  progress: progress,
                ),
        );

        if (!isSmartTv) return app;

        // Map Smart TV remote OK/Select and Gamepad A globally to ActivateIntent
        return Shortcuts(
          shortcuts: const <ShortcutActivator, Intent>{
            SingleActivator(LogicalKeyboardKey.select): ActivateIntent(),
            SingleActivator(LogicalKeyboardKey.gameButtonA): ActivateIntent(),
          },
          child: app,
        );
      },
    );
  }
}
