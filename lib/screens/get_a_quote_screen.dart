import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/mock_categories.dart';
import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import '../widgets/category_card.dart';
import '../widgets/quote_detail_sheet.dart';
import '../widgets/sahay_bubble.dart';

class GetAQuoteScreen extends StatelessWidget {
  const GetAQuoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _header(context),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 100),
                    children: [
                      const SizedBox(height: 8),
                      const Center(
                        child: Text('💡', style: TextStyle(fontSize: 44)),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'What are you looking for?',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: context.textPrimary,
                          fontWeight: FontWeight.w800,
                          fontSize: 24,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Our advisors compare 40+ insurers to find your '
                        'best match.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: context.textSecondary,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 20),
                      _infoBanner(context),
                      const SizedBox(height: 20),
                      ..._categoryRows(context),
                      const SizedBox(height: 4),
                      _quizCard(context),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              right: 16,
              bottom: 16,
              child: SahayAssistant(
                onTapAsk: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Opening Sahay chat…'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _categoryRows(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < mockCategories.length; i += 2) {
      final left = mockCategories[i];
      final right = i + 1 < mockCategories.length
          ? mockCategories[i + 1]
          : null;
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: CategoryCard(
                  category: left,
                  onTap: () => showQuoteDetailSheet(context, left),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: right != null
                    ? CategoryCard(
                        category: right,
                        onTap: () => showQuoteDetailSheet(context, right),
                      )
                    : const SizedBox(),
              ),
            ],
          ),
        ),
      );
    }
    return rows;
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      child: Row(
        children: [
          _squareButton(
            context,
            icon: Icons.arrow_back_rounded,
            onTap: () => Navigator.maybePop(context),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              'Get a Quote',
              style: TextStyle(
                color: context.textPrimary,
                fontWeight: FontWeight.w800,
                fontSize: 21,
              ),
            ),
          ),
          _talkToAdvisorButton(context),
          const SizedBox(width: 8),
          _squareButton(
            context,
            icon: context.isDark
                ? Icons.light_mode_rounded
                : Icons.dark_mode_rounded,
            onTap: () {
              context.read<ThemeController>().toggle();
            },
          ),
        ],
      ),
    );
  }

  Widget _talkToAdvisorButton(BuildContext context) {
    return Material(
      color: context.card,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Opening advisor chat…'),
              duration: Duration(seconds: 1),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: context.cardBorder),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.call_outlined, size: 15, color: context.textPrimary),
              const SizedBox(width: 6),
              Text(
                'Talk to advisor',
                style: TextStyle(
                  color: context.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _squareButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: 44,
      height: 44,
      child: Material(
        color: context.card,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Icon(icon, color: context.textPrimary, size: 20),
        ),
      ),
    );
  }

  Widget _infoBanner(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF34C989).withOpacity(0.12),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('💰', style: TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  color: context.textPrimary,
                  fontSize: 13.5,
                  height: 1.4,
                ),
                children: const [
                  TextSpan(
                    text: 'Tap any card ',
                    style: const TextStyle(
                      color: Color(0xFF34C989),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  TextSpan(
                    text:
                        'to see real cost estimates, avg claims & '
                        'settlement ratios.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _quizCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFF5A623).withOpacity(0.16),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.trending_up_rounded,
              color: Color(0xFFF5A623),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Not sure what you need?',
                  style: TextStyle(
                    color: context.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Take the OI Protection Quiz — free, 4 minutes',
                  style: TextStyle(color: context.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: context.accent),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Start',
                  style: TextStyle(
                    color: context.accent,
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 14,
                  color: context.accent,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
