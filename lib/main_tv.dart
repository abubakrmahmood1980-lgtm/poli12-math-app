import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data/repositories/curriculum_repository.dart';
import 'data/repositories/progress_repository.dart';
import 'data/services/local_storage_service.dart';
import 'main.dart';

/// Dedicated Smart TV entrypoint (Android TV, Google TV, Fire TV, and generic
/// Android TV Boxes like MXQ/X96/Mi Box). Always launches directly in full
/// 10-foot Cinema TV Mode with landscape lock and D-pad remote control.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  final storage = LocalStorageService();
  final progress = ProgressRepository(storage);
  await progress.load();

  runApp(
    Poli12MathApp(
      curriculum: const OfflineCurriculumRepository(),
      progress: progress,
      isSmartTv: true,
    ),
  );
}
