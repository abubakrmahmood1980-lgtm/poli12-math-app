import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poli12_math_app/data/repositories/curriculum_repository.dart';
import 'package:poli12_math_app/data/repositories/progress_repository.dart';
import 'package:poli12_math_app/data/services/local_storage_service.dart';
import 'package:poli12_math_app/main.dart';
import 'package:poli12_math_app/ui/tv/tv_app_shell.dart';

void main() {
  test('Curriculum integrity: Chapters 1-6 only, 24 lessons, 72 valid MCQs, 48 flashcards', () {
    const repo = OfflineCurriculumRepository();
    expect(repo.chapters.length, 6);
    expect(repo.chapters.map((c) => c.id).toList(), [1, 2, 3, 4, 5, 6]);
    expect(repo.allLessons.length, 24);
    expect(repo.diagrams.length, 18);
    expect(repo.animations.length, 6);
    expect(repo.infographics.length, 6);
    expect(repo.flashcards.length, 48);
    expect(repo.authenticQuestions.length, 48);
    expect(repo.predicted2027Questions.length, 24);
    expect(repo.allQuestions.length, 72);

    for (final q in repo.allQuestions) {
      expect(q.chapterId, inInclusiveRange(1, 6));
      expect(q.options.length, 4);
      expect(q.correctIndex, inInclusiveRange(0, 3));
      expect(q.solutionStepsKu, isNotEmpty);
    }
  });

  testWidgets('App renders cleanly on Desktop, iPad, iPhone, and Android viewports', (tester) async {
    final storage = LocalStorageService(inMemoryOnly: true);
    final progress = ProgressRepository(storage);
    await progress.load();

    addTearDown(tester.view.resetPhysicalSize);
    tester.view.devicePixelRatio = 1.0;

    // 1. Desktop (1280x800)
    tester.view.physicalSize = const Size(1280, 800);
    await tester.pumpWidget(
      Poli12MathApp(
        curriculum: const OfflineCurriculumRepository(),
        progress: progress,
      ),
    );
    await tester.pump();
    expect(find.byType(NavigationRail), findsOneWidget);

    // 2. iPad Landscape (1024x768)
    tester.view.physicalSize = const Size(1024, 768);
    await tester.pumpWidget(
      Poli12MathApp(
        curriculum: const OfflineCurriculumRepository(),
        progress: progress,
      ),
    );
    await tester.pump();
    expect(find.byType(NavigationRail), findsOneWidget);

    // 3. iPad Portrait (820x1180)
    tester.view.physicalSize = const Size(820, 1180);
    await tester.pumpWidget(
      Poli12MathApp(
        curriculum: const OfflineCurriculumRepository(),
        progress: progress,
      ),
    );
    await tester.pump();
    expect(find.byType(NavigationRail), findsOneWidget);

    // 4. iPhone 15 Pro (390x844)
    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpWidget(
      Poli12MathApp(
        curriculum: const OfflineCurriculumRepository(),
        progress: progress,
      ),
    );
    await tester.pump();
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('Smart TV 10-foot UI renders cleanly on 1080p and 720p with remote tabs',
      (tester) async {
    final storage = LocalStorageService(inMemoryOnly: true);
    final progress = ProgressRepository(storage);
    await progress.load();

    addTearDown(tester.view.resetPhysicalSize);
    tester.view.devicePixelRatio = 1.0;

    // 1. Full HD Smart TV (1920x1080)
    tester.view.physicalSize = const Size(1920, 1080);
    await tester.pumpWidget(
      Poli12MathApp(
        curriculum: const OfflineCurriculumRepository(),
        progress: progress,
        isSmartTv: true,
      ),
    );
    await tester.pump();
    expect(find.byType(TvAppShell), findsOneWidget);
    expect(find.text('تەلەفزیۆنی زیرەک'), findsOneWidget);

    // Navigate through all Smart TV tabs cleanly with zero overflows
    for (final label in [
      'وانەکانی پۆلی ١٢',
      'مۆشن و وێنە HD',
      'فلاش کارتی TV',
      'تاقیکردنەوەی وزاری',
      'پێشبینی ٢٠٢٦–٢٧',
    ]) {
      await tester.tap(find.text(label).first);
      await tester.pump();
    }

    // Verify D-pad select key works without throwing
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pump();

    // 2. HD Ready Smart TV (1280x720)
    tester.view.physicalSize = const Size(1280, 720);
    await tester.pumpWidget(
      Poli12MathApp(
        curriculum: const OfflineCurriculumRepository(),
        progress: progress,
        isSmartTv: true,
      ),
    );
    await tester.pump();
    expect(find.byType(TvAppShell), findsOneWidget);
  });
}
