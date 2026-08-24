/// A single selectable answer for a [QuestQuestion].
///
/// [isGap] marks whether picking this option means the user has a
/// protection gap on that question (used to compute the final score).
class QuestOption {
  final String label;
  final bool isGap;

  const QuestOption({required this.label, this.isGap = true});
}

/// A single question in the "Quest" protection-gap flow.
class QuestQuestion {
  /// Full question text shown on the question screen.
  final String title;

  /// Short label used in the "Your results" list on the completion screen.
  /// Kept short on purpose — the UI truncates long lines with an ellipsis.
  final String shortTitle;

  final List<QuestOption> options;

  const QuestQuestion({
    required this.title,
    required this.shortTitle,
    required this.options,
  });
}