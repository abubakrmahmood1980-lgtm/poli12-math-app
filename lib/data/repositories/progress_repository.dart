import 'package:flutter/foundation.dart';
import '../models/curriculum_models.dart';
import '../services/local_storage_service.dart';

class ProgressRepository extends ChangeNotifier {
  ProgressRepository(this._storage);

  final LocalStorageService _storage;

  static const _kCompletedLessons = 'completed_lessons_v1';
  static const _kFlashcardLevels = 'flashcard_levels_v1';
  static const _kWrongQuestionIds = 'wrong_question_ids_v1';
  static const _kSolvedQuestionIds = 'solved_question_ids_v1';
  static const _kBookmarkedQuestions = 'bookmarked_questions_v1';
  static const _kExamHistory = 'exam_history_v1';
  static const _kDarkMode = 'dark_mode_v1';
  static const _kFontScale = 'font_scale_v1';

  Set<String> _completedLessons = {};
  Map<String, int> _flashcardLevels = {}; // 0: unseen, 1: review, 2: good, 3: mastered
  Set<String> _wrongQuestionIds = {};
  Set<String> _solvedQuestionIds = {};
  Set<String> _bookmarkedQuestions = {};
  List<ExamAttemptRecord> _examHistory = [];
  bool _isDarkMode = true;
  double _fontScale = 1.0;

  Set<String> get completedLessons => Set.unmodifiable(_completedLessons);
  Map<String, int> get flashcardLevels => Map.unmodifiable(_flashcardLevels);
  Set<String> get wrongQuestionIds => Set.unmodifiable(_wrongQuestionIds);
  Set<String> get solvedQuestionIds => Set.unmodifiable(_solvedQuestionIds);
  Set<String> get bookmarkedQuestions => Set.unmodifiable(_bookmarkedQuestions);
  List<ExamAttemptRecord> get examHistory => List.unmodifiable(_examHistory);
  bool get isDarkMode => _isDarkMode;
  double get fontScale => _fontScale;

  Future<void> load() async {
    await _storage.init();
    _completedLessons = _storage.getStringList(_kCompletedLessons).toSet();
    _flashcardLevels = _storage.getIntMap(_kFlashcardLevels);
    _wrongQuestionIds = _storage.getStringList(_kWrongQuestionIds).toSet();
    _solvedQuestionIds = _storage.getStringList(_kSolvedQuestionIds).toSet();
    _bookmarkedQuestions = _storage.getStringList(_kBookmarkedQuestions).toSet();
    _examHistory = _storage
        .getJsonList(_kExamHistory)
        .map(ExamAttemptRecord.fromJson)
        .toList();
    _isDarkMode = _storage.getBool(_kDarkMode, defaultValue: true);
    _fontScale = _storage.getDouble(_kFontScale, defaultValue: 1.0);
    notifyListeners();
  }

  bool isLessonCompleted(String lessonId) => _completedLessons.contains(lessonId);

  Future<void> toggleLessonCompleted(String lessonId) async {
    if (_completedLessons.contains(lessonId)) {
      _completedLessons.remove(lessonId);
    } else {
      _completedLessons.add(lessonId);
    }
    await _storage.setStringList(_kCompletedLessons, _completedLessons.toList());
    notifyListeners();
  }

  int getFlashcardLevel(String cardId) => _flashcardLevels[cardId] ?? 0;

  int get masteredFlashcardsCount =>
      _flashcardLevels.values.where((v) => v >= 3).length;

  Future<void> rateFlashcard(String cardId, int level) async {
    _flashcardLevels[cardId] = level.clamp(0, 3);
    await _storage.setIntMap(_kFlashcardLevels, _flashcardLevels);
    notifyListeners();
  }

  Future<void> recordQuestionResult(String questionId, bool isCorrect) async {
    _solvedQuestionIds.add(questionId);
    if (isCorrect) {
      _wrongQuestionIds.remove(questionId);
    } else {
      _wrongQuestionIds.add(questionId);
    }
    await _storage.setStringList(_kSolvedQuestionIds, _solvedQuestionIds.toList());
    await _storage.setStringList(_kWrongQuestionIds, _wrongQuestionIds.toList());
    notifyListeners();
  }

  bool isBookmarked(String questionId) => _bookmarkedQuestions.contains(questionId);

  Future<void> toggleBookmark(String questionId) async {
    if (_bookmarkedQuestions.contains(questionId)) {
      _bookmarkedQuestions.remove(questionId);
    } else {
      _bookmarkedQuestions.add(questionId);
    }
    await _storage.setStringList(
        _kBookmarkedQuestions, _bookmarkedQuestions.toList());
    notifyListeners();
  }

  Future<void> saveExamAttempt(ExamAttemptRecord record) async {
    _examHistory.insert(0, record);
    if (_examHistory.length > 30) {
      _examHistory = _examHistory.sublist(0, 30);
    }
    await _storage.setJsonList(
      _kExamHistory,
      _examHistory.map((e) => e.toJson()).toList(),
    );
    notifyListeners();
  }

  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    await _storage.setBool(_kDarkMode, _isDarkMode);
    notifyListeners();
  }

  Future<void> setFontScale(double scale) async {
    _fontScale = scale.clamp(0.85, 1.3);
    await _storage.setDouble(_kFontScale, _fontScale);
    notifyListeners();
  }
}
