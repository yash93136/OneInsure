import 'package:flutter/material.dart';
import 'package:oneinsure/data/mock_advisors.dart';
import 'package:oneinsure/screens/ai_chat_screen.dart';
import 'package:oneinsure/screens/call_screen.dart';
import 'package:oneinsure/widgets/advisor_card.dart';
import 'package:oneinsure/widgets/section_chip.dart';
import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';

class AdvisorListScreen extends StatefulWidget {
  const AdvisorListScreen({super.key});

  @override
  State<AdvisorListScreen> createState() => _AdvisorListScreenState();
}

class _AdvisorListScreenState extends State<AdvisorListScreen> {
  String _specialisation = 'All';
  String _language = 'All';

  static const specialisations = [
    ['All', null],
    ['Health', '🏥'],
    ['Term', '🛡️'],
    ['Car', '🚗'],
    ['Two-wheeler', '🏍️'],
  ];

  static const languages = ['All', 'English', 'Hindi', 'Tamil', 'Kannada'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _header(context),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                children: [
                  _freeCard(context),
                  const SizedBox(height: 16),
                  _hurryCard(context),
                  const SizedBox(height: 24),
                  _sectionLabel(context, 'SPECIALISATION'),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 44,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: specialisations.map((s) {
                        final label = s[0] as String;
                        final emoji = s[1] as String?;
                        return SectionChip(
                          label: label,
                          emoji: emoji,
                          selected: _specialisation == label,
                          onTap: () => setState(() => _specialisation = label),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 18),
                  _sectionLabel(context, 'LANGUAGE'),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 44,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: languages.map((lang) {
                        return SectionChip(
                          label: lang,
                          selected: _language == lang,
                          onTap: () => setState(() => _language = lang),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ...mockAdvisors.map((a) => AdvisorCard(advisor: a)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      child: Row(
        children: [
          _roundIconButton(
            context,
            icon: Icons.arrow_back_rounded,
            onTap: () => Navigator.maybePop(context),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              'Talk to an Advisor',
              style: TextStyle(
                color: context.textPrimary,
                fontWeight: FontWeight.w800,
                fontSize: 22,
              ),
            ),
          ),
          // Demo-only theme switcher (not part of the original design) so
          // you can preview both the dark and light UI in one run.
          _roundIconButton(
            context,
            icon: context.isDark
                ? Icons.light_mode_rounded
                : Icons.dark_mode_rounded,
            onTap: ThemeController.toggle,
          ),
        ],
      ),
    );
  }

  Widget _roundIconButton(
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

  Widget _sectionLabel(BuildContext context, String text) {
    return Text(
      text,
      style: TextStyle(
        color: context.textSecondary,
        fontWeight: FontWeight.w700,
        fontSize: 12,
        letterSpacing: 0.6,
      ),
    );
  }

  Widget _freeCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.isDark ? const Color(0xFF1B2712) : context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Every conversation is free.',
            style: TextStyle(
              color: context.textPrimary,
              fontWeight: FontWeight.w800,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'No wallet. No timer. We only earn if you ever buy or renew a '
            'policy — and only with your consent.',
            style: TextStyle(color: context.textSecondary, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _hurryCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('⚡', style: TextStyle(fontSize: 18)),
              const SizedBox(width: 8),
              Text(
                'In a hurry?',
                style: TextStyle(
                  color: context.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Connect instantly with the next available advisor — no '
            'booking needed.',
            style: TextStyle(color: context.textSecondary, height: 1.4),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFF5A623), Color(0xFFE8890C)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ChatScreen()),
                    );
                  },
                  child: const Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.flash_on_rounded, color: Colors.white),
                        SizedBox(width: 8),
                        Text(
                          'Instant Connect',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
