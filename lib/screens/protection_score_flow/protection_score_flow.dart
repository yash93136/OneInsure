import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oneinsure/theme/app_theme.dart';



TextStyle _font() => TextStyle(fontFamily: GoogleFonts.plusJakartaSans().fontFamily);

// ----------------------------------------------------------------
// SHARED WIDGETS
// ----------------------------------------------------------------

class _ScreenScaffold extends StatelessWidget {
  final String title;
  final Widget child;
  final VoidCallback? onBack;

  const _ScreenScaffold({
    required this.title,
    required this.child,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: DefaultTextStyle.merge(
          style: _font(),
          child: Column(
            children: [
              _header(context),
              Expanded(child: child),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(17, 12, 17, 14),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: context.cardBorder)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onBack ?? () => Navigator.of(context).maybePop(),
            child: Container(
              width: 43,
              height: 43,
              decoration: BoxDecoration(
                color: context.card,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.arrow_back, color: context.textPrimary, size: 20),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: context.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String text;
  final IconData? trailingIcon;
  final IconData? leadingIcon;
  final VoidCallback onTap;

  const _PrimaryButton({
    required this.text,
    required this.onTap,
    this.trailingIcon,
    this.leadingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 54,
        width: double.infinity,
        decoration: BoxDecoration(
          color: context.accent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leadingIcon != null) ...[
              Icon(leadingIcon, color: Colors.white, size: 18),
              const SizedBox(width: 8),
            ],
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (trailingIcon != null) ...[
              const SizedBox(width: 8),
              Icon(trailingIcon, color: Colors.white, size: 18),
            ],
          ],
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  final String text;
  final IconData? leadingIcon;
  final VoidCallback onTap;

  const _SecondaryButton({
    required this.text,
    required this.onTap,
    this.leadingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 54,
        width: double.infinity,
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: context.cardBorder),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leadingIcon != null) ...[
              Icon(leadingIcon, color: context.textPrimary, size: 17),
              const SizedBox(width: 8),
            ],
            Text(
              text,
              style: TextStyle(
                color: context.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const _OptionTile({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: context.card,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: context.cardBorder),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    color: context.textPrimary,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(Icons.chevron_right, color: context.textSecondary, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

/// Segmented ring used on the intro + score screens (72/100, 68/100 etc).
class _ProtectionRing extends StatelessWidget {
  final int score;
  final double size;

  const _ProtectionRing({required this.score, this.size = 156});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _RingPainter(color: context.accent, trackColor: context.cardBorder),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$score',
                style: TextStyle(
                  color: context.textPrimary,
                  fontSize: 40,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                '/ 100',
                style: TextStyle(color: context.textSecondary, fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final Color color;
  final Color trackColor;

  _RingPainter({required this.color, required this.trackColor});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final strokeWidth = size.width * 0.075;
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawArc(rect.deflate(strokeWidth / 2), 0, 6.283, false, trackPaint);

    final arcPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // four rounded arcs with gaps, decorative ring style
    const sweep = 1.15; // radians per segment
    const gap = 0.35; // radians gap between segments
    double start = -1.9;
    for (int i = 0; i < 4; i++) {
      canvas.drawArc(rect.deflate(strokeWidth / 2), start, sweep, false, arcPaint);
      start += sweep + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.trackColor != trackColor;
}

class _ProgressBar extends StatelessWidget {
  final double progress; // 0..1

  const _ProgressBar({required this.progress});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: Container(
        height: 4,
        color: context.cardBorder,
        alignment: Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: progress.clamp(0.0, 1.0),
          child: Container(color: context.accent),
        ),
      ),
    );
  }
}

class _AchievementBanner extends StatefulWidget {
  final String title;
  final String message;

  const _AchievementBanner({required this.title, required this.message});

  @override
  State<_AchievementBanner> createState() => _AchievementBannerState();
}

class _AchievementBannerState extends State<_AchievementBanner> {
  bool _dismissed = false;

  @override
  Widget build(BuildContext context) {
    if (_dismissed) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
      decoration: BoxDecoration(
        color: const Color(0xFF20C56A).withOpacity(context.isDark ? .12 : .08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF20C56A).withOpacity(.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('🏆', style: TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    color: Color(0xFF20C56A),
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  widget.message,
                  style: TextStyle(color: context.textSecondary, fontSize: 12.5, height: 1.3),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => setState(() => _dismissed = true),
            child: Icon(Icons.close, color: context.textSecondary, size: 18),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------
// 1. INTRO SCREEN
// ----------------------------------------------------------------

class ProtectionScoreIntroScreen extends StatelessWidget {
  final int previewScore;

  const ProtectionScoreIntroScreen({super.key, this.previewScore = 72});

  @override
  Widget build(BuildContext context) {
    return _ScreenScaffold(
      title: 'OI Protection Score',
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 40, 20, 24),
        child: Column(
          children: [
            _ProtectionRing(score: previewScore),
            const SizedBox(height: 28),
            Text(
              'How well protected are you\nand your family?',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: context.textPrimary,
                fontSize: 26,
                fontWeight: FontWeight.w800,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              '19 quick questions. Completely private. No purchase required. Takes about 4 minutes.',
              textAlign: TextAlign.center,
              style: TextStyle(color: context.textSecondary, fontSize: 13.5, height: 1.4),
            ),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _feature('🔒', '100% Private', context),
                _feature('⏱️', '4 Minutes', context),
                _feature('🎯', 'Personalised', context),
              ],
            ),
            const SizedBox(height: 30),
            _PrimaryButton(
              text: 'Calculate My Protection Score',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const QuizFlowScreen()),
              ),
            ),
            const SizedBox(height: 12),
            _SecondaryButton(
              text: 'Continue as Existing Customer',
              onTap: () {
                // TODO: route to the existing-customer login/lookup flow.
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _feature(String emoji, String label, BuildContext context) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 24)),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: context.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// ----------------------------------------------------------------
// 2. QUIZ — data + reusable question screen
// ----------------------------------------------------------------

class QuizQuestion {
  final String description;
  final String question;
  final List<String> options;
  final String? achievementTitle;
  final String? achievementMessage;

  const QuizQuestion({
    required this.description,
    required this.question,
    required this.options,
    this.achievementTitle,
    this.achievementMessage,
  });
}

// Questions 1–10, 13 and 14 are copied verbatim from the reference
// screenshots. Questions 11, 12, and 15–19 weren't shown, so they're
// filled in with placeholder copy in the same style — swap in the real
// text when you have it.
final List<QuizQuestion> quizQuestions = [
  const QuizQuestion(
    description:
        'This helps us understand your financial responsibility and how many people need protection if something happens to you.',
    question: 'Who depends on your income?',
    options: ['Just me', 'Spouse only', 'Spouse + 1 child', 'Spouse + 2+ children', 'Elderly parents', 'Joint family'],
  ),
  const QuizQuestion(
    description: 'Your income determines the right sum insured and premium affordability for your protection needs.',
    question: 'What is your monthly household income?',
    options: ['Under ₹50K', '₹50K – ₹1L', '₹1L – ₹2L', '₹2L – ₹5L', '₹5L – ₹10L', 'Above ₹10L'],
  ),
  const QuizQuestion(
    description: 'Medical emergencies are the #1 cause of financial distress in India. Knowing your health cover helps us identify gaps.',
    question: 'Do you have a health insurance policy?',
    options: ['No health cover at all', 'Only employer cover', 'Personal cover < ₹5L', 'Personal cover ₹5–10L', 'Cover ₹10–25L', 'Cover above ₹25L'],
    achievementTitle: 'Outstanding!',
    achievementMessage: "You're in the top 5% with ₹25L+ health cover.",
  ),
  const QuizQuestion(
    description: 'With rising hospitalisation costs, the right cover amount is critical for true protection.',
    question: 'What is your current health cover amount?',
    options: ['₹2 Lakh', '₹3 Lakh', '₹5 Lakh', '₹10 Lakh', '₹25 Lakh', 'Not sure'],
  ),
  const QuizQuestion(
    description: 'Term insurance ensures your family can maintain their lifestyle even without your income.',
    question: 'Do you have a term life insurance policy?',
    options: ['No term policy', 'Cover under ₹25L', 'Cover ₹25–50L', 'Cover ₹50L–1Cr', 'Cover ₹1–2Cr', 'Cover above ₹2Cr'],
    achievementTitle: 'Outstanding!',
    achievementMessage: "You're in the top 5% with ₹25L+ health cover.",
  ),
  const QuizQuestion(
    description: 'Vehicle insurance is mandatory and protects you from significant financial liability.',
    question: 'Do you own a vehicle?',
    options: ['No vehicle', 'Only two-wheeler', 'Only car', 'Both car & bike', 'Multiple cars', 'Commercial vehicle'],
  ),
  const QuizQuestion(
    description: 'Many vehicles remain uninsured after the first year, creating both legal and financial risk.',
    question: 'Are your vehicles insured?',
    options: ['Not applicable', 'Only third party', 'Comprehensive cover', 'Both insured fully', 'One insured only', 'Expired / lapsed'],
  ),
  const QuizQuestion(
    description: "Loans need protection too — a loan protection cover ensures your family isn't burdened.",
    question: 'Do you have any outstanding loans?',
    options: ['No loans', 'Home loan only', 'Car loan', 'Personal loan', 'Multiple loans', 'Business loan'],
  ),
  const QuizQuestion(
    description: 'Higher outstanding debt requires proportionally higher life cover to protect your family.',
    question: 'What is your total loan outstanding?',
    options: ['No loans', 'Under ₹10L', '₹10–25L', '₹25–50L', '₹50L–1Cr', 'Above ₹1Cr'],
    achievementTitle: 'Outstanding!',
    achievementMessage: "You're in the top 5% with ₹25L+ health cover.",
  ),
  const QuizQuestion(
    description: 'Employer cover ends when your job does. Personal cover ensures continuity of protection.',
    question: 'Does your employer provide health insurance?',
    options: ['No employer cover', 'Cover under ₹2L', 'Cover ₹2–5L', 'Cover ₹5–10L', 'Cover above ₹10L', 'Self-employed'],
  ),
  // TODO: replace with real copy for Q11
  const QuizQuestion(
    description: 'This helps us understand any dependents with special medical or care needs.',
    question: 'Does anyone in your family have a pre-existing condition?',
    options: ['No', 'Yes – self', 'Yes – spouse', 'Yes – child', 'Yes – parent', 'Prefer not to say'],
  ),
  // TODO: replace with real copy for Q12
  const QuizQuestion(
    description: 'Home insurance protects against fire, theft, and natural disasters.',
    question: 'Do you have home insurance?',
    options: ['No cover', 'Structure only', 'Contents only', 'Structure + contents', 'Not sure', 'Not applicable'],
  ),
  const QuizQuestion(
    description: 'Accidents can lead to disability, reducing your earning capacity permanently.',
    question: 'Do you have personal accident cover?',
    options: ['No accident cover', 'Employer-provided', 'Standalone ₹25L', 'Standalone ₹50L', 'Standalone ₹1Cr+', 'Not sure'],
  ),
  const QuizQuestion(
    description: 'International medical emergencies cost ₹10–50 Lakh. Even domestic trips carry risk.',
    question: 'Have you bought travel insurance for trips?',
    options: ['Never travel', 'Domestic only', 'International only', 'Always insure trips', 'Sometimes', 'Never buy travel insurance'],
  ),
  // TODO: replace with real copy for Q15
  const QuizQuestion(
    description: 'Nominees ensure your family receives claim payouts quickly and without disputes.',
    question: 'Have you added nominees to all your policies?',
    options: ['Yes, all policies', 'Some policies', 'No nominees added', 'Not sure', 'N/A – no policies', 'Planning to soon'],
  ),
  // TODO: replace with real copy for Q16
  const QuizQuestion(
    description: 'Keeping documents digitally makes claims and renewals far easier for your family.',
    question: 'Are your policy documents stored digitally?',
    options: ['Yes, all in one place', 'Some are digital', 'Mostly paper', 'Not organised at all', 'Not sure', 'N/A'],
  ),
  // TODO: replace with real copy for Q17
  const QuizQuestion(
    description: 'A super top-up is a low-cost way to raise your effective health cover significantly.',
    question: 'Do you have a health super top-up plan?',
    options: ['No top-up', 'Under ₹10L', '₹10–25L', '₹25–50L', 'Above ₹50L', 'Not sure'],
  ),
  // TODO: replace with real copy for Q18
  const QuizQuestion(
    description: 'Critical illness cover pays a lump sum on diagnosis, separate from your hospitalisation cover.',
    question: 'Do you have a critical illness cover?',
    options: ['No cover', 'Under ₹10L', '₹10–25L', '₹25–50L', 'Above ₹50L', 'Not sure'],
  ),
  // TODO: replace with real copy for Q19
  const QuizQuestion(
    description: 'This helps us understand how often you review and update your protection.',
    question: 'When did you last review your insurance coverage?',
    options: ['Within 6 months', '6–12 months ago', '1–2 years ago', 'Over 2 years ago', 'Never reviewed', 'Not sure'],
  ),
];

class QuizFlowScreen extends StatefulWidget {
  const QuizFlowScreen({super.key});

  @override
  State<QuizFlowScreen> createState() => _QuizFlowScreenState();
}

class _QuizFlowScreenState extends State<QuizFlowScreen> {
  int _index = 0;
  final List<String> _answers = [];

  void _selectOption(String option) {
    _answers.add(option);
    if (_index < quizQuestions.length - 1) {
      setState(() => _index++);
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const ScoreResultScreen(score: 68)),
      );
    }
  }

  void _goBack() {
    if (_index == 0) {
      Navigator.of(context).maybePop();
    } else {
      setState(() {
        _index--;
        if (_answers.isNotEmpty) _answers.removeLast();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = quizQuestions[_index];
    return _ScreenScaffold(
      title: 'Question ${_index + 1} of ${quizQuestions.length}',
      onBack: _goBack,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ProgressBar(progress: (_index) / quizQuestions.length),
            const SizedBox(height: 18),
            Text(
              q.description,
              style: TextStyle(color: context.textSecondary, fontSize: 14, height: 1.4),
            ),
            const SizedBox(height: 12),
            Text(
              q.question,
              style: TextStyle(
                color: context.textPrimary,
                fontSize: 22,
                fontWeight: FontWeight.w800,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 18),
            ...q.options.map((o) => _OptionTile(text: o, onTap: () => _selectOption(o))),
            if (q.achievementTitle != null) ...[
              const SizedBox(height: 8),
              _AchievementBanner(
                title: q.achievementTitle!,
                message: q.achievementMessage ?? '',
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------
// 3. SCORE RESULT
// ----------------------------------------------------------------

class ScoreResultScreen extends StatelessWidget {
  final int score;

  const ScoreResultScreen({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return _ScreenScaffold(
      title: 'Your Score',
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 40, 20, 24),
        child: Column(
          children: [
            _ProtectionRing(score: score),
            const SizedBox(height: 20),
            const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 30),
            const SizedBox(height: 14),
            Text(
              'Good, but gaps exist',
              style: TextStyle(
                color: context.accent,
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Your family has meaningful protection, but we found a few critical gaps that could cost you significantly.',
              textAlign: TextAlign.center,
              style: TextStyle(color: context.textSecondary, fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 26),
            _PrimaryButton(
              text: 'See My Full Breakdown',
              trailingIcon: Icons.arrow_forward,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CoverageBreakdownScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------
// 4. COVERAGE BREAKDOWN
// ----------------------------------------------------------------

class CoverageItem {
  final String label;
  final int score;
  final String note;
  final Color color;

  const CoverageItem({
    required this.label,
    required this.score,
    required this.note,
    required this.color,
  });
}

const List<CoverageItem> coverageItems = [
  CoverageItem(label: 'Health Cover', score: 68, note: 'Cover adequate, but no top-up', color: Color(0xFFFFA000)),
  CoverageItem(label: 'Life / Term', score: 85, note: 'Adequate cover', color: Color(0xFF20C56A)),
  CoverageItem(label: 'Critical Illness', score: 15, note: 'No standalone cover found', color: Color(0xFFFF4D5D)),
  CoverageItem(label: 'Vehicle Insurance', score: 92, note: 'Comprehensive, fully current', color: Color(0xFF20C56A)),
  CoverageItem(label: 'Personal Accident', score: 0, note: 'Not covered', color: Color(0xFFFF4D5D)),
  CoverageItem(label: 'Travel Insurance', score: 60, note: 'Covered sometimes', color: Color(0xFFFFA000)),
];

class CoverageBreakdownScreen extends StatelessWidget {
  const CoverageBreakdownScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _ScreenScaffold(
      title: 'Your OI Protection Score',
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Coverage Breakdown',
              style: TextStyle(color: context.textPrimary, fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              'How well covered you and your family are in each area',
              textAlign: TextAlign.center,
              style: TextStyle(color: context.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              decoration: BoxDecoration(
                color: context.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: context.cardBorder),
              ),
              child: Column(
                children: [
                  for (int i = 0; i < coverageItems.length; i++) ...[
                    _coverageRow(context, coverageItems[i]),
                    if (i != coverageItems.length - 1)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        child: Divider(height: 1, color: context.cardBorder),
                      ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 22),
            _PrimaryButton(
              text: 'See My Top 3 Priorities',
              trailingIcon: Icons.arrow_forward,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const TopPrioritiesScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _coverageRow(BuildContext context, CoverageItem item) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.label,
                  style: TextStyle(
                    color: context.textPrimary,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                '${item.score}/100',
                style: TextStyle(color: item.color, fontSize: 15.5, fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Container(
              height: 5,
              color: context.cardBorder,
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: (item.score / 100).clamp(0.02, 1.0),
                child: Container(color: item.color),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(item.note, style: TextStyle(color: context.textSecondary, fontSize: 12.5)),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------
// 5. TOP PRIORITIES
// ----------------------------------------------------------------

class PriorityGroup {
  final String label;
  final Color color;
  final List<String> items;

  const PriorityGroup({required this.label, required this.color, required this.items});
}

const List<PriorityGroup> priorityGroups = [
  PriorityGroup(
    label: 'HIGH PRIORITY',
    color: Color(0xFFFF4D5D),
    items: [
      'Add Critical Illness cover — you have zero protection for cancer/heart',
      'Personal Accident cover is missing — income at risk if disabled',
    ],
  ),
  PriorityGroup(
    label: 'MEDIUM HIGH',
    color: Color(0xFFFFA000),
    items: [
      'Increase term cover to 15× annual income',
      'Add a Health Super Top-Up to ₹50L',
    ],
  ),
  PriorityGroup(
    label: 'MEDIUM',
    color: Color(0xFFE8B84B),
    items: [
      'Link all policies to eIA account',
      'Set up auto-renewal reminders',
    ],
  ),
];

class TopPrioritiesScreen extends StatelessWidget {
  const TopPrioritiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _ScreenScaffold(
      title: 'Top Protection Priorities',
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your Top Priorities',
              style: TextStyle(color: context.textPrimary, fontSize: 24, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              "Based on your score and what matters most to your family's security",
              style: TextStyle(color: context.textSecondary, fontSize: 13.5, height: 1.4),
            ),
            const SizedBox(height: 18),
            for (final group in priorityGroups) ...[
              _priorityCard(context, group),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 6),
            _PrimaryButton(
              text: 'Get My Action Plan',
              trailingIcon: Icons.arrow_forward,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ActionPlanFormScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _priorityCard(BuildContext context, PriorityGroup group) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: group.color.withOpacity(context.isDark ? .10 : .07),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: group.color.withOpacity(.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            group.label,
            style: TextStyle(
              color: group.color,
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: .6,
            ),
          ),
          const SizedBox(height: 12),
          for (final item in group.items)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 7),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(color: group.color, shape: BoxShape.circle),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      item,
                      style: TextStyle(color: context.textPrimary, fontSize: 14.5, height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------
// 6. ACTION PLAN FORM
// ----------------------------------------------------------------

class ActionPlanFormScreen extends StatefulWidget {
  const ActionPlanFormScreen({super.key});

  @override
  State<ActionPlanFormScreen> createState() => _ActionPlanFormScreenState();
}

class _ActionPlanFormScreenState extends State<ActionPlanFormScreen> {
  final _nameController = TextEditingController(text: 'Arjun Sharma');
  final _mobileController = TextEditingController(text: '+91 98765 43210');
  String _preferredTime = 'Morning';
  bool _sendEmail = true;
  bool _sendSms = true;

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _ScreenScaffold(
      title: 'Your Personalised Action Plan',
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: context.card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: context.cardBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your report includes:',
                    style: TextStyle(color: context.textPrimary, fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 12),
                  _reportLine('📊', 'Full OI Protection Score breakdown', context),
                  _reportLine('🔍', 'Identified gaps in family coverage', context),
                  _reportLine('🖼️', 'Personalised action plan', context),
                  _reportLine('💡', 'Product recommendations with pricing', context),
                  _reportLine('👤', 'Advisor match based on your needs', context),
                ],
              ),
            ),
            const SizedBox(height: 22),
            _fieldLabel('Full Name', context),
            _textField(_nameController, context),
            const SizedBox(height: 16),
            _fieldLabel('Mobile Number', context),
            _textField(_mobileController, context, keyboardType: TextInputType.phone),
            const SizedBox(height: 16),
            _fieldLabel('Preferred time to call', context),
            Row(
              children: [
                _timePill('Morning', context),
                const SizedBox(width: 10),
                _timePill('Afternoon', context),
                const SizedBox(width: 10),
                _timePill('Evening', context),
              ],
            ),
            const SizedBox(height: 18),
            _checkboxRow('Send report to email', _sendEmail, (v) => setState(() => _sendEmail = v), context),
            const SizedBox(height: 10),
            _checkboxRow('Send via SMS / WhatsApp', _sendSms, (v) => setState(() => _sendSms = v), context),
            const SizedBox(height: 22),
            _PrimaryButton(
              text: 'Send My Detailed Report',
              leadingIcon: Icons.send_rounded,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ReportSentScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _reportLine(String emoji, String text, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 15)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: TextStyle(color: context.textSecondary, fontSize: 13.5)),
          ),
        ],
      ),
    );
  }

  Widget _fieldLabel(String text, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: TextStyle(color: context.textSecondary, fontSize: 13)),
    );
  }

  Widget _textField(TextEditingController controller, BuildContext context,
      {TextInputType? keyboardType}) {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.cardBorder),
      ),
      alignment: Alignment.centerLeft,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(color: context.textPrimary, fontSize: 15, fontWeight: FontWeight.w600),
        decoration: const InputDecoration(border: InputBorder.none, isDense: true),
      ),
    );
  }

  Widget _timePill(String label, BuildContext context) {
    final selected = _preferredTime == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _preferredTime = label),
        child: Container(
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? context.accent : context.card,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: selected ? context.accent : context.cardBorder),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? Colors.white : context.textSecondary,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  Widget _checkboxRow(String label, bool value, ValueChanged<bool> onChanged, BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Row(
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: value ? context.accent : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: value ? context.accent : context.cardBorder, width: 1.5),
            ),
            child: value ? const Icon(Icons.check, color: Colors.white, size: 15) : null,
          ),
          const SizedBox(width: 10),
          Text(label, style: TextStyle(color: context.textPrimary, fontSize: 14.5)),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------
// 7. REPORT SENT
// ----------------------------------------------------------------

class ReportSentScreen extends StatelessWidget {
  const ReportSentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _ScreenScaffold(
      title: 'Report Sent!',
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 40, 20, 24),
        child: Column(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: const Color(0xFF20C56A).withOpacity(context.isDark ? .16 : .10),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, color: Color(0xFF20C56A), size: 32),
            ),
            const SizedBox(height: 20),
            Text(
              'Your Report is on the Way',
              textAlign: TextAlign.center,
              style: TextStyle(color: context.textPrimary, fontSize: 24, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            Text(
              "We've sent your personalised protection plan to +91 98765 43210. An advisor will call you during your preferred time.",
              textAlign: TextAlign.center,
              style: TextStyle(color: context.textSecondary, fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 26),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: context.card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: context.cardBorder),
              ),
              child: Column(
                children: [
                  Text(
                    'YOUR ASSIGNED ADVISOR',
                    style: TextStyle(
                      color: context.textSecondary,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: .6,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: context.bg.withOpacity(.4),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.person, color: context.textSecondary),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Rahul Mehta',
                              style: TextStyle(color: context.textPrimary, fontSize: 15, fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'CFP · Health & Term Specialist',
                              style: TextStyle(color: context.textSecondary, fontSize: 12),
                            ),
                            const SizedBox(height: 3),
                            const Text(
                              'Will call during Morning',
                              style: TextStyle(color: Color(0xFF20C56A), fontSize: 12.5, fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            _PrimaryButton(
              text: 'Upload My Policies for Review',
              onTap: () {
                // TODO: route to the policy-upload / vault flow.
              },
            ),
            const SizedBox(height: 12),
            _SecondaryButton(
              text: 'Back to Home',
              leadingIcon: Icons.home_outlined,
              onTap: () => Navigator.of(context).popUntil((r) => r.isFirst),
            ),
          ],
        ),
      ),
    );
  }
}
