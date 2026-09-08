import 'package:flutter/material.dart';
import 'package:oneinsure/screens/talk_to_advisor_screen.dart';
import 'package:oneinsure/screens/quest/quest_question.dart';
import 'package:oneinsure/theme/app_theme.dart';


/// Results screen shown after all 5 questions are answered.
/// Score = number of questions answered WITHOUT a gap.
class QuestCompleteScreen extends StatelessWidget {
  final List<QuestQuestion> questions;
  final List<bool> gapAnswers; // true = that question is a protection gap

  const QuestCompleteScreen({
    super.key,
    required this.questions,
    required this.gapAnswers,
  });

  int get _gapsCount => gapAnswers.where((isGap) => isGap).length;
  int get _score => questions.length - _gapsCount;

  @override
  Widget build(BuildContext context) {
    final total = questions.length;
    final gaps = _gapsCount;
    final score = _score;

    // Green when nothing is wrong, red once at least one gap shows up —
    // matches the two reference screens (5/5 green, 0/5 red).
    final ringScoreColor = gaps == 0 ? AppTheme.success : AppTheme.danger;

    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Row(
                children: [
                  Material(
                    color: context.card,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => Navigator.of(context).popUntil(
                        (route) => route.isFirst,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Icon(Icons.arrow_back, color: context.textPrimary),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Quest Complete',
                    style: TextStyle(
                      color: context.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: context.cardBorder),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                child: Column(
                  children: [
                    // Score ring
                    Container(
                      width: 140,
                      height: 140,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: context.accent, width: 3),
                      ),
                      child: Text(
                        '$score/$total',
                        style: TextStyle(
                          color: ringScoreColor,
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    // XP pill
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: context.accentDim,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.bolt, color: context.accent, size: 18),
                          const SizedBox(width: 6),
                          Text(
                            '+50 XP earned',
                            style: TextStyle(
                              color: context.accent,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      '$gaps ${gaps == 1 ? 'gap' : 'gaps'} found — fixable',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: context.textPrimary,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Your family has $gaps protection ${gaps == 1 ? 'gap' : 'gaps'} '
                      'that could be addressed quickly and affordably.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: context.textSecondary,
                        fontSize: 15,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 28),
                    // Results card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: context.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: context.cardBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'YOUR RESULTS',
                            style: TextStyle(
                              color: context.textSecondary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1.1,
                            ),
                          ),
                          const SizedBox(height: 12),
                          for (var i = 0; i < questions.length; i++) ...[
                            _ResultRow(
                              label: questions[i].shortTitle,
                              isGap: gapAnswers[i],
                            ),
                            if (i != questions.length - 1)
                              Divider(height: 20, color: context.cardBorder),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AdvisorListScreen(),
                          ),
                        ),
                        icon: const Icon(Icons.call, size: 18),
                        label: const Text('Talk through the gaps — free'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.accent,
                          foregroundColor:
                              context.isDark ? Colors.black : Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context)
                            .popUntil((route) => route.isFirst),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: context.textPrimary,
                          backgroundColor: context.card,
                          side: BorderSide(color: context.cardBorder),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        child: const Text('Back to Learn'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final String label;
  final bool isGap;

  const _ResultRow({required this.label, required this.isGap});

  @override
  Widget build(BuildContext context) {
    final color = isGap ? AppTheme.danger : AppTheme.success;
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(
            isGap ? Icons.priority_high : Icons.check,
            color: color,
            size: 14,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: color,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}