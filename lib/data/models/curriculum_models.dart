import 'package:flutter/material.dart';

class MathChapter {
  const MathChapter({
    required this.id,
    required this.numberKu,
    required this.titleKu,
    required this.titleEn,
    required this.subtitleKu,
    required this.wizariWeightPercent,
    required this.typicalQuestionRange,
    required this.accentColor,
    required this.icon,
    required this.lessons,
    required this.keyInfographicId,
    required this.examAdviceKu,
  });

  final int id;
  final String numberKu;
  final String titleKu;
  final String titleEn;
  final String subtitleKu;
  final int wizariWeightPercent;
  final String typicalQuestionRange;
  final Color accentColor;
  final IconData icon;
  final List<MathLesson> lessons;
  final String keyInfographicId;
  final String examAdviceKu;
}

class MathLesson {
  const MathLesson({
    required this.id,
    required this.chapterId,
    required this.code,
    required this.titleKu,
    required this.titleEn,
    required this.summaryKu,
    required this.objectivesKu,
    required this.keyConceptKu,
    required this.steps,
    required this.formulas,
    required this.goldenTips,
    required this.commonTraps,
    required this.diagramIds,
    required this.animationIds,
    required this.infographicIds,
    required this.checkpoints,
  });

  final String id;
  final int chapterId;
  final String code;
  final String titleKu;
  final String titleEn;
  final String summaryKu;
  final List<String> objectivesKu;
  final String keyConceptKu;
  final List<SolutionStepBox> steps;
  final List<FormulaItem> formulas;
  final List<TipItem> goldenTips;
  final List<TipItem> commonTraps;
  final List<String> diagramIds;
  final List<String> animationIds;
  final List<String> infographicIds;
  final List<CheckpointItem> checkpoints;
}

class SolutionStepBox {
  const SolutionStepBox({
    required this.stepNumber,
    required this.titleKu,
    required this.explanationKu,
    this.formulaLatex,
  });

  final int stepNumber;
  final String titleKu;
  final String explanationKu;
  final String? formulaLatex;
}

class FormulaItem {
  const FormulaItem({
    required this.titleKu,
    required this.latex,
    required this.noteKu,
    this.isWizariFavorite = false,
  });

  final String titleKu;
  final String latex;
  final String noteKu;
  final bool isWizariFavorite;
}

class TipItem {
  const TipItem({
    required this.titleKu,
    required this.bodyKu,
    this.formulaLatex,
  });

  final String titleKu;
  final String bodyKu;
  final String? formulaLatex;
}

class CheckpointItem {
  const CheckpointItem({
    required this.questionKu,
    required this.hintKu,
    required this.answerLatex,
    required this.solutionStepsKu,
  });

  final String questionKu;
  final String hintKu;
  final String answerLatex;
  final List<String> solutionStepsKu;
}

enum FlashcardCategory {
  formula,
  trap,
  graph,
  trueFalse,
  theorem,
}

extension FlashcardCategoryExt on FlashcardCategory {
  String get labelKu => switch (this) {
        FlashcardCategory.formula => 'یاسا و هاوکێشە',
        FlashcardCategory.trap => 'تەڵەی وزاری',
        FlashcardCategory.graph => 'خوێندنەوەی وێنە',
        FlashcardCategory.trueFalse => 'ڕاست و هەڵە',
        FlashcardCategory.theorem => 'سەلمێنراو و پێناسە',
      };

  IconData get icon => switch (this) {
        FlashcardCategory.formula => Icons.functions_rounded,
        FlashcardCategory.trap => Icons.warning_amber_rounded,
        FlashcardCategory.graph => Icons.show_chart_rounded,
        FlashcardCategory.trueFalse => Icons.rule_rounded,
        FlashcardCategory.theorem => Icons.auto_awesome_rounded,
      };
}

class FlashcardItem {
  const FlashcardItem({
    required this.id,
    required this.chapterId,
    required this.lessonCode,
    required this.category,
    required this.frontKu,
    this.frontLatex,
    required this.backKu,
    this.backLatex,
    this.diagramId,
    this.mnemonicKu,
  });

  final String id;
  final int chapterId;
  final String lessonCode;
  final FlashcardCategory category;
  final String frontKu;
  final String? frontLatex;
  final String backKu;
  final String? backLatex;
  final String? diagramId;
  final String? mnemonicKu;
}

enum QuestionStyle {
  calculation,
  graphReading,
  parameterFinding,
  conceptual,
  application,
}

extension QuestionStyleExt on QuestionStyle {
  String get labelKu => switch (this) {
        QuestionStyle.calculation => 'هەژمارکردن',
        QuestionStyle.graphReading => 'خوێندنەوەی وێنە',
        QuestionStyle.parameterFinding => 'دۆزینەوەی نەزانراو',
        QuestionStyle.conceptual => 'تێگەیشتن / ڕاست و هەڵە',
        QuestionStyle.application => 'جێبەجێکردن',
      };
}

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.chapterId,
    required this.lessonCode,
    required this.yearTag,
    required this.style,
    required this.questionKu,
    this.questionLatex,
    this.diagramId,
    required this.options,
    required this.correctIndex,
    required this.solutionStepsKu,
    this.goldenShortcutKu,
    this.isPredicted2027 = false,
    this.predictionConfidence,
    this.predictionReasonKu,
  });

  final String id;
  final int chapterId;
  final String lessonCode;
  final String yearTag;
  final QuestionStyle style;
  final String questionKu;
  final String? questionLatex;
  final String? diagramId;
  final List<String> options;
  final int correctIndex;
  final List<String> solutionStepsKu;
  final String? goldenShortcutKu;
  final bool isPredicted2027;
  final int? predictionConfidence;
  final String? predictionReasonKu;
}

class DiagramSpec {
  const DiagramSpec({
    required this.id,
    required this.chapterId,
    required this.lessonCode,
    required this.titleKu,
    required this.subtitleKu,
    required this.formulaLatex,
    required this.keyTakeawayKu,
    required this.examNoteKu,
  });

  final String id;
  final int chapterId;
  final String lessonCode;
  final String titleKu;
  final String subtitleKu;
  final String formulaLatex;
  final String keyTakeawayKu;
  final String examNoteKu;
}

class AnimationSpec {
  const AnimationSpec({
    required this.id,
    required this.chapterId,
    required this.lessonCode,
    required this.titleKu,
    required this.subtitleKu,
    required this.descriptionKu,
    required this.formulaLatex,
    required this.interactiveHintKu,
  });

  final String id;
  final int chapterId;
  final String lessonCode;
  final String titleKu;
  final String subtitleKu;
  final String descriptionKu;
  final String formulaLatex;
  final String interactiveHintKu;
}

class InfographicSpec {
  const InfographicSpec({
    required this.id,
    required this.chapterId,
    required this.titleKu,
    required this.subtitleKu,
  });

  final String id;
  final int chapterId;
  final String titleKu;
  final String subtitleKu;
}

class ExamAttemptRecord {
  const ExamAttemptRecord({
    required this.id,
    required this.titleKu,
    required this.correctCount,
    required this.totalCount,
    required this.timestampIso,
    required this.durationSeconds,
  });

  final String id;
  final String titleKu;
  final int correctCount;
  final int totalCount;
  final String timestampIso;
  final int durationSeconds;

  double get percent => totalCount == 0 ? 0 : (correctCount / totalCount) * 100;

  Map<String, dynamic> toJson() => {
        'id': id,
        'titleKu': titleKu,
        'correctCount': correctCount,
        'totalCount': totalCount,
        'timestampIso': timestampIso,
        'durationSeconds': durationSeconds,
      };

  factory ExamAttemptRecord.fromJson(Map<String, dynamic> json) =>
      ExamAttemptRecord(
        id: json['id'] as String,
        titleKu: json['titleKu'] as String,
        correctCount: json['correctCount'] as int,
        totalCount: json['totalCount'] as int,
        timestampIso: json['timestampIso'] as String,
        durationSeconds: json['durationSeconds'] as int? ?? 0,
      );
}
