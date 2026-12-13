import '../models/curriculum_models.dart';
import '../seed/chapters_data.dart';
import '../seed/flashcards_data.dart';
import '../seed/visuals_data.dart';
import '../seed/wizari_authentic_data.dart';
import '../seed/wizari_predicted_2027_data.dart';

/// Single offline source of truth for all Grade 12 Scientific Math content
/// (Chapters 1–6 only; Chapters 7 & 8 explicitly excluded).
class OfflineCurriculumRepository {
  const OfflineCurriculumRepository();

  List<MathChapter> get chapters => kAllChapters;
  List<MathLesson> get allLessons => kAllLessons;
  List<DiagramSpec> get diagrams => kAllDiagrams;
  List<AnimationSpec> get animations => kAllAnimations;
  List<InfographicSpec> get infographics => kAllInfographics;
  List<FlashcardItem> get flashcards => kAllFlashcards;
  List<QuizQuestion> get authenticQuestions => kAuthenticWizariQuestions;
  List<QuizQuestion> get predicted2027Questions => kPredicted2027Questions;
  List<QuizQuestion> get allQuestions => kAllQuizQuestions;

  DiagramSpec? diagramById(String id) {
    for (final d in kAllDiagrams) {
      if (d.id == id) return d;
    }
    return null;
  }

  AnimationSpec? animationById(String id) {
    for (final a in kAllAnimations) {
      if (a.id == id) return a;
    }
    return null;
  }

  InfographicSpec? infographicById(String id) {
    for (final i in kAllInfographics) {
      if (i.id == id) return i;
    }
    return null;
  }

  List<QuizQuestion> questionsForChapter(int chapterId) =>
      kAllQuizQuestions.where((q) => q.chapterId == chapterId).toList();

  List<FlashcardItem> flashcardsForChapter(int chapterId) =>
      kAllFlashcards.where((f) => f.chapterId == chapterId).toList();
}
