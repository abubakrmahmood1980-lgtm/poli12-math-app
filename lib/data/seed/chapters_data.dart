import '../models/curriculum_models.dart';
import 'chapters_1_3_data.dart';
import 'chapters_4_6_data.dart';

final List<MathChapter> kAllChapters = [
  ...kChapters1to3,
  ...kChapters4to6,
];

List<MathLesson> get kAllLessons =>
    [for (final ch in kAllChapters) ...ch.lessons];

MathLesson? findLessonById(String id) {
  for (final l in kAllLessons) {
    if (l.id == id) return l;
  }
  return null;
}

MathChapter? findChapterById(int id) {
  for (final ch in kAllChapters) {
    if (ch.id == id) return ch;
  }
  return null;
}
