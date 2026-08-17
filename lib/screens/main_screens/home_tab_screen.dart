import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oneinsure/screens/policy/add_policy_screen.dart';
import 'package:oneinsure/screens/protection_score_flow/protection_score_flow.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/expert_card.dart';
import 'package:oneinsure/widgets/quickaction_card.dart';
import '../adviso_rlist_screen.dart';
import '../policy/policy_detail_screen.dart';
import '../video_detail/video_detail_screen.dart';

// NOTE: uses the `google_fonts` package for Plus Jakarta Sans.
// Add `google_fonts: ^6.2.1` (or latest) to pubspec.yaml dependencies.

class HomeScreen extends StatefulWidget {
  final VoidCallback? onVaultTap;
  final VoidCallback? onSahayTap;
  final VoidCallback? onLearnTap;
  const HomeScreen({super.key, this.onVaultTap, this.onSahayTap, this.onLearnTap});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedNav = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        bottom: false,
        child: DefaultTextStyle.merge(
          style: TextStyle(
            fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
          ),
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: _header()),
              SliverToBoxAdapter(child: _welcomeCard()),
              SliverToBoxAdapter(child: _protectionCard()),
              SliverToBoxAdapter(child: _explore()),
              SliverToBoxAdapter(child: _sahayCard()),
              SliverToBoxAdapter(child: _expertCard()),
              SliverToBoxAdapter(child: _attention()),
              SliverToBoxAdapter(child: _quickActions()),
              SliverToBoxAdapter(child: _education()),
              SliverToBoxAdapter(child: _family()),
              const SliverToBoxAdapter(child: SizedBox(height: 18)),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 12, 17, 12),
      child: Row(
        children: [
          Container(
            width: 29,
            height: 29,
            decoration: BoxDecoration(
              color: context.accent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.lightbulb_outline_rounded,
              color: Colors.white,
              size: 19,
            ),
          ),
          const SizedBox(width: 8),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'One',
                  style: TextStyle(
                    color: context.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextSpan(
                  text: 'Insure',
                  style: TextStyle(
                    color: context.accent,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AdvisorListScreen()),
            ),
            child: Container(
              height: 31,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: context.card,
                borderRadius: BorderRadius.circular(9),
                border: Border.all(color: context.cardBorder),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.phone_outlined,
                    size: 14,
                    color: context.textPrimary,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    'Talk to advisor',
                    style: TextStyle(
                      color: context.textPrimary,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // WELCOME CARD
  // ============================================================

  Widget _welcomeCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 17),
      child: Container(
        height: 218,
        padding: const EdgeInsets.fromLTRB(18, 17, 18, 15),
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: context.cardBorder),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -30,
              top: -40,
              child: Container(
                width: 105,
                height: 105,
                decoration: BoxDecoration(
                  color: context.accent.withOpacity(.10),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Good morning 👋',
                            style: TextStyle(
                              color: context.textSecondary,
                              fontSize: 11,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Arjun',
                            style: TextStyle(
                              color: context.textPrimary,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: context.accent.withOpacity(.25),
                      ),
                      child: const Icon(
                        Icons.person,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 13),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: widget.onVaultTap,
                        child: _numberCard('4', 'Policies'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: widget.onVaultTap,
                        child: _numberCard('2', 'Need attention', orange: true),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AdvisorListScreen(),
                    ),
                  ),
                  child: Container(
                    height: 40,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: context.accent,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.phone_outlined,
                          color: Colors.white,
                          size: 15,
                        ),
                        const SizedBox(width: 5),
                        const Text(
                          'Talk to an advisor – free',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _numberCard(String number, String label, {bool orange = false}) {
    return Container(
      height: 68,
      decoration: BoxDecoration(
        color: context.bg.withOpacity(.22),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: context.cardBorder),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            number,
            style: TextStyle(
              color: orange ? context.accent : context.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            style: TextStyle(
              color: orange
                  ? context.accent.withOpacity(.8)
                  : context.textSecondary,
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PROTECTION SCORE
  // ============================================================
  Widget _protectionCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 14, 17, 0),
      child: Container(
        height: 154,
        padding: const EdgeInsets.fromLTRB(17, 15, 17, 15),
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: context.cardBorder),
        ),
        child: Column(
          children: [
            // TOP CONTENT
            Expanded(
              child: Row(
                children: [
                  // SCORE
                  SizedBox(
                    width: 65,
                    height: 65,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 61,
                          height: 61,
                          child: CircularProgressIndicator(
                            value: .72,
                            strokeWidth: 5,
                            backgroundColor: context.cardBorder,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              context.accent,
                            ),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '72',
                              style: TextStyle(
                                color: context.textPrimary,
                                fontSize: 16,
                                height: 1,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '/ 100',
                              style: TextStyle(
                                color: context.textSecondary,
                                fontSize: 7,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 13),

                  // TEXT
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'OI PROTECTION SCORE',
                          style: TextStyle(
                            color: context.textSecondary,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            letterSpacing: .5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Good, but gaps exist',
                          style: TextStyle(
                            color: context.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          "You're missing critical illness and\n"
                          "accident cover.",
                          style: TextStyle(
                            color: context.textSecondary,
                            fontSize: 10,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // FULL WIDTH BUTTON
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProtectionScoreIntroScreen(),
                  ),
                );
              },
              child: Container(
                height: 40,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: context.accent, width: 1),
                ),
                child: Row(
                  children: [
                    Text(
                      "See what's missing",
                      style: TextStyle(
                        color: context.accent,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: context.accent,
                      size: 19,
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
  // ============================================================
  // EXPLORE
  // ============================================================

  Widget _explore() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 20, 0, 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 17),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'EXPLORE',
                      style: TextStyle(
                        color: context.textSecondary,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        letterSpacing: .8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Plans Worth a Look',
                      style: TextStyle(
                        color: context.textPrimary,
                        fontSize: 15,
                        height: 1.1,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                Container(
                  height: 37,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: context.accent, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Get a quote',
                        style: TextStyle(
                          color: context.accent,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: context.accent,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            height: 113,
            child: ListView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.zero,
              children: [
                _planCard(
                  emoji: '🏥',
                  title: 'Health',
                  description:
                      'Covers hospitalization,\nsurgery & day-care\nprocedures.',
                  price: 'From ₹600/month',
                  onQuote: widget.onVaultTap ?? () {},
                ),

                _planCard(
                  emoji: '🚗',
                  title: 'Car',
                  description:
                      'Comprehensive\ncover for your\nvehicle & third-\nparty.',
                  price: 'From ₹900/month',
                  onQuote: widget.onVaultTap ?? () {},
                ),

                _planCard(
                  emoji: '🏍️',
                  title: 'Two-\nWheeler',
                  description:
                      'Mandatory + own-\ndamage cover for\nyour bike or\nscooter.',
                  price: 'From ₹200/month',
                  onQuote: widget.onVaultTap ?? () {},
                ),

                _planCard(
                  emoji: '🛡️',
                  title: 'Term Life',
                  description:
                      'Protect your family\nwith affordable\nlife cover.',
                  price: 'From ₹500/month',
                  onQuote: widget.onVaultTap ?? () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.only(right: 17),
            child: Center(
              child: Text(
                'Tap a card to see details & pricing ↑',
                style: TextStyle(
                  color: context.textSecondary,
                  fontSize: 9,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _planCard({
    required String emoji,
    required String title,
    required String description,
    required String price,
    required VoidCallback onQuote,
  }) {
    return _ExplorePlanCard(
      emoji: emoji,
      title: title,
      description: description,
      price: price,
      onQuote: onQuote,
    );
  }
  // ============================================================
  // SAHAY
  // ============================================================

  Widget _sahayCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 14, 17, 0),
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 18, 24, 20),
        decoration: BoxDecoration(
          color: context.isDark
              ? const Color(0xFF00304A)
              : const Color(0xFFE9E8FF),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: context.isDark
                ? const Color(0xFF007FB8)
                : const Color(0xFFBDB9FF),
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: context.isDark
                          ? const [Color(0xFF19A9F5), Color(0xFF836BFF)]
                          : const [Color(0xFF7168FF), Color(0xFF9A8CFF)],
                    ),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.auto_awesome,
                    color: Colors.white,
                    size: 27,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ask Sahay',
                        style: TextStyle(
                          color: context.isDark
                              ? const Color(0xFFF5F7FC)
                              : const Color(0xFF171A2E),
                          fontSize: 18,
                          height: 1.05,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Your policy explainer, trained on your covers',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: context.isDark
                              ? const Color(0xFF9BAFC0)
                              : const Color(0xFF6E7180),
                          fontSize: 11,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 17),

            _question(
              'Explain my health policy',
              onTap: widget.onSahayTap ?? () {},
            ),

            const SizedBox(height: 8),

            _question('Am I over-insured?', onTap: widget.onSahayTap ?? () {}),

            const SizedBox(height: 8),

            _question(
              'How much term cover do I need?',
              onTap: widget.onSahayTap ?? () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _question(String text, {required VoidCallback onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          height: 42,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: context.isDark
                ? const Color(0xFF123E59)
                : const Color(0xFFF0EFFF),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: context.isDark
                  ? const Color(0xFF22506A)
                  : const Color(0xFFE0DEFF),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    color: context.isDark
                        ? const Color(0xFFF2F5F8)
                        : const Color(0xFF171A2E),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              Icon(
                Icons.chevron_right_rounded,
                color: context.isDark
                    ? const Color(0xFF61798A)
                    : const Color(0xFF77738E),
                size: 21,
              ),
            ],
          ),
        ),
      ),
    );
  }
  // ============================================================
  // EXPERT
  // ============================================================

  Widget _expertCard() {
    return ExpertCard(
      onMeeting: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const AdvisorListScreen(),
          ),
        );
      },
    );
  }

  // ============================================================
  // ATTENTION
  // ============================================================
  Widget _attention() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 17, 17, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ACTION NEEDED',
            style: TextStyle(
              color: context.textSecondary,
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: .8,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            'Needs Your Attention',
            style: TextStyle(
              color: context.textPrimary,
              fontSize: 16,
              height: 1.1,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 12),

          _attentionItem(
            '🏥',
            'Star Health Family Floater',
            'Expiring in 23 days',
          ),

          const SizedBox(height: 9),

          _attentionItem(
            '🏍️',
            'ICICI Lombard Two Wheeler',
            'Expired — renew now',
          ),
        ],
      ),
    );
  }

  Widget _attentionItem(String emoji, String title, String warning) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const AddPolicyScreen()),
      ),
      child: Container(
      height: 70,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: context.isDark
            ? const Color(0xFF00304A)
            : const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: context.isDark
              ? const Color(0xFF31505B)
              : const Color(0xFFF0DDBD),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // --------------------------------------------------
          // ICON BOX
          // --------------------------------------------------
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: context.isDark
                  ? const Color(0xFF123E59)
                  : const Color(0xFFF4F1E9),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Text(emoji, style: const TextStyle(fontSize: 19)),
          ),

          const SizedBox(width: 14),

          // --------------------------------------------------
          // TITLE + WARNING
          // --------------------------------------------------
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: context.textPrimary,
                    fontSize: 12,
                    height: 1.1,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 5),

                Row(
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      color: Color(0xFFFFA000),
                      size: 16,
                    ),

                    const SizedBox(width: 4),

                    Text(
                      warning,
                      style: const TextStyle(
                        color: Color(0xFFFFA000),
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // --------------------------------------------------
          // ARROW
          // --------------------------------------------------
          Icon(
            Icons.chevron_right_rounded,
            color: context.isDark
                ? const Color(0xFF526D7C)
                : const Color(0xFF9DA3AE),
            size: 23,
          ),
        ],
      ),
    ),
    );
  }

  // ============================================================
  // QUICK ACTIONS
  // ============================================================
  //
  // NOTE: In the reference screenshots, these cards are FLIP cards.
  // Front face = plain icon + title only (theme card color / border).
  // Back face  = the colored, detailed card with description + Go button.
  // (Image 1 shows "File a Claim" already flipped to its back face while
  // the other three are still on their front face — that's the flip
  // interaction, not four different static designs.)

  Widget _quickActions() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 17, 17, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Actions',
            style: TextStyle(
              color: context.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(
                child: QuickActionCard(
                  title: 'Add a Policy',
                  description:
                      'Scan, import via eIA or type in any existing policy to your vault.',
                  button: 'Go →',
                  color: const Color(0xFF6C63F0),
                  icon: Icons.add_circle_outline,
                  onGo: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (_) => const AddPolicyScreen(),
                    //   ),
                    // );
                  },
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: QuickActionCard(
                  title: 'File a Claim',
                  description:
                      'Our advisors handle all paperwork & follow-up — completely free.',
                  button: 'Go →',
                  color: const Color(0xFF20C56A),
                  icon: Icons.description_outlined,
                  onGo: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (_) => const FileClaimScreen(),
                    //   ),
                    // );
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: QuickActionCard(
                  title: 'Talk to Advisor',
                  description:
                      'Free call with a certified advisor. No pressure, no timer.',
                  button: 'Go →',
                  color: const Color(0xFFFFA000),
                  icon: Icons.phone_outlined,
                  onGo: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (_) => const TalkToAdvisorScreen(),
                    //   ),
                    // );
                  },
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: QuickActionCard(
                  title: 'Get a Quote',
                  description:
                      'Compare 40+ insurers in minutes. Best price, guaranteed.',
                  button: 'Go →',
                  color: const Color(0xFFE83E9C),
                  icon: Icons.show_chart_rounded,
                  onGo: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (_) => const GetQuoteScreen(),
                    //   ),
                    // );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // EDUCATION
  // ============================================================

  Widget _education() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 18, 0, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 17),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'EDUCATION',
                      style: TextStyle(
                        color: context.textSecondary,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        letterSpacing: .7,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Watch & Learn',
                      style: TextStyle(
                        color: context.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const VideoDetailScreen()),
                  ),
                  child: Container(
                  height: 32,
                  padding: const EdgeInsets.symmetric(horizontal: 9),
                  decoration: BoxDecoration(
                    border: Border.all(color: context.accent.withOpacity(.4)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.video_library_outlined,
                        color: context.accent,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: widget.onLearnTap,
                        child: Text(
                        'All videos',
                        style: TextStyle(
                          color: context.accent,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      ),
                    ],
                  ),
                ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 171,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _video(
                  'HEALTH',
                  'What is a Deductible? (Plain English)',
                  '4:32',
                  Icons.medical_services_outlined,
                ),
                const SizedBox(width: 10),
                _video(
                  'TERM LIFE',
                  'How Much Term Cover Do You Actually Need?',
                  '5:10',
                  Icons.phone_android_outlined,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _video(String category, String title, String duration, IconData icon) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const VideoDetailScreen()),
      ),
      child: Container(
      width: 173,
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.cardBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 88,
            width: double.infinity,
            color: context.isDark
                ? const Color(0xFF34343B)
                : const Color(0xFFD7D7DD),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  icon,
                  size: 50,
                  color: context.textSecondary.withOpacity(.45),
                ),
                Container(
                  width: 34,
                  height: 34,
                  decoration: const BoxDecoration(
                    color: Colors.black54,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                Positioned(
                  right: 6,
                  bottom: 5,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2,
                    ),
                    color: Colors.black54,
                    child: Text(
                      duration,
                      style: const TextStyle(color: Colors.white, fontSize: 8),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(9, 8, 9, 7),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category,
                  style: TextStyle(
                    color: context.accent,
                    fontSize: 8,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: context.textPrimary,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    );
  }

  // ============================================================
  // FAMILY
  // ============================================================

  Widget _family() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 17, 17, 0),
      child: Container(
        padding: const EdgeInsets.fromLTRB(17, 15, 17, 14),
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: context.cardBorder),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'COVERAGE',
                      style: TextStyle(
                        color: context.textSecondary,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        letterSpacing: .7,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Your Family',
                      style: TextStyle(
                        color: context.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Icon(
                  Icons.people_outline,
                  color: context.textSecondary,
                  size: 14,
                ),
                const SizedBox(width: 3),
                Text(
                  '4 members',
                  style: TextStyle(color: context.textSecondary, fontSize: 9),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _member(
              'Arjun Sharma',
              'You · 4 policies',
              'Covered',
              true,
              Icons.person,
            ),
            _member(
              'Priya Sharma',
              'Spouse · 34 yrs',
              'Covered',
              true,
              Icons.person_2,
            ),
            _member(
              'Rohan Sharma',
              'Son · 8 yrs',
              'Covered',
              true,
              Icons.child_care,
            ),
            _member(
              'Meena Sharma',
              'Mother · 62 yrs',
              'At risk',
              false,
              Icons.person_outline,
            ),
          ],
        ),
      ),
    );
  }

  Widget _member(
    String name,
    String relation,
    String status,
    bool covered,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        children: [
          Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: context.bg.withOpacity(.3),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: context.textSecondary, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: context.textPrimary,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  relation,
                  style: TextStyle(color: context.textSecondary, fontSize: 8),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: covered
                  ? const Color(0xFF00B86B).withOpacity(.12)
                  : const Color(0xFFFF4D5D).withOpacity(.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: covered
                    ? const Color(0xFF00B86B)
                    : const Color(0xFFFF4D5D),
                fontSize: 8,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExplorePlanCard extends StatefulWidget {
  final String emoji;
  final String title;
  final String description;
  final String price;
  final VoidCallback onQuote;

  const _ExplorePlanCard({
    required this.emoji,
    required this.title,
    required this.description,
    required this.price,
    required this.onQuote,
  });

  @override
  State<_ExplorePlanCard> createState() => _ExplorePlanCardState();
}

class _ExplorePlanCardState extends State<_ExplorePlanCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flip() {
    if (_controller.isAnimating) return;

    if (_controller.value < .5) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      height: 113,
      margin: const EdgeInsets.only(right: 12),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _flip,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final value = _controller.value;
            final angle = value * math.pi;

            final showFront = value < .5;

            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, .0015)
                ..rotateY(angle),
              child: showFront
                  ? _front(context)
                  : Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()..rotateY(math.pi),
                      child: _back(context),
                    ),
            );
          },
        ),
      ),
    );
  }

  // ============================================================
  // FRONT
  // ============================================================

  Widget _front(BuildContext context) {
    return Container(
      width: 90,
      height: 113,
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.cardBorder, width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(widget.emoji, style: const TextStyle(fontSize: 27, height: 1)),

          const SizedBox(height: 15),

          Text(
            widget.title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: context.textSecondary,
              fontSize: 12,
              height: 1.15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BACK
  // ============================================================

  Widget _back(BuildContext context) {
    return Container(
      width: 90,
      height: 113,
      padding: const EdgeInsets.fromLTRB(8, 9, 8, 8),
      decoration: BoxDecoration(
        color: context.isDark
            ? const Color(0xFF171C45)
            : const Color(0xFFE9E8FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.accent, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TITLE
          Row(
            children: [
              Text(widget.emoji, style: const TextStyle(fontSize: 12)),
              const SizedBox(width: 3),
              Expanded(
                child: Text(
                  widget.title.replaceAll('\n', ' '),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: context.textPrimary,
                    fontSize: 11,
                    height: 1.1,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          // DESCRIPTION
          Expanded(
            child: Text(
              widget.description,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: context.textSecondary,
                fontSize: 8,
                height: 1.25,
              ),
            ),
          ),

          const SizedBox(height: 4),

          // GET QUOTE
          GestureDetector(
            onTap: widget.onQuote,
            child: Container(
              height: 27,
              width: double.infinity,
              decoration: BoxDecoration(
                color: context.accent,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Get Quote →',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 8.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
