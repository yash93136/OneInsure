import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oneinsure/screens/file%20a%20claim/claims_hub_screen.dart';
import 'package:oneinsure/screens/policy/add_policy_screen.dart';
import 'package:oneinsure/screens/protection_score_flow/protection_score_flow.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/appcolor.dart';
import 'package:oneinsure/widgets/custom_appbar.dart';
import 'package:oneinsure/widgets/expert_card.dart';
import 'package:oneinsure/widgets/quickaction_card.dart';
import '../talk_to_advisor_screen.dart';
import '../video_detail/video_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback? onVaultTap;
  final VoidCallback? onSahayTap;
  final VoidCallback? onLearnTap;
  const HomeScreen({
    super.key,
    this.onVaultTap,
    this.onSahayTap,
    this.onLearnTap,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedNav = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: CustomAppBar.brand(context: context),
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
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
    );
  }

  Widget _welcomeCard() {
    final isDark = context.isDark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 14),
      child: Stack(
        children: [
          Positioned.fill(
            child: SvgPicture.asset(
              context.isDark
                  ? 'assets/svg_img/welcome_dark.svg'
                  : 'assets/svg_img/welcome_light.svg',
              fit: BoxFit.fill,
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(18, 17, 18, 15),
            child: Column(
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
                            style: GoogleFonts.plusJakartaSans(
                              color: const Color(0xFF94A3B8),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Arjun',
                            style: GoogleFonts.plusJakartaSans(
                              color: context.isDark
                                  ? AppColors.white
                                  : AppColors.black,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              height: 33 / 22,
                              letterSpacing: 0,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: context.isDark
                              ? AppColors.blue.withValues(alpha: 0.3)
                              : AppColors.lightPurple,
                          width: 2,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/image/man.png',
                          width: 44,
                          height: 44,
                          fit: BoxFit.cover,
                        ),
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
                    const SizedBox(width: 15),
                    Expanded(
                      child: GestureDetector(
                        onTap: widget.onVaultTap,
                        child: _numberCard('2', 'Need attention', orange: true),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AdvisorListScreen(),
                    ),
                  ),
                  child: Container(
                    height: 50,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.orange : AppColors.lightblue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.phone_outlined,
                          color: Colors.white,
                          size: 15,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Talk to an advisor — free',
                          style: GoogleFonts.plusJakartaSans(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _numberCard(String number, String label, {bool orange = false}) {
    return Container(
      height: 79,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: orange
            ? AppColors.orangeTransparent10
            : AppColors.purpleTransparent6,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: orange ? const Color(0x1AF59E0B) : const Color(0x0FFFFFFF),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            number,
            style: GoogleFonts.plusJakartaSans(
              color: orange ? AppColors.orange : context.onAccent,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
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
    final isDark = context.isDark;
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 14, 17, 0),
      child: Container(
        width: 353,
        height: 178.5,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkNavy : const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark
                ? AppColors.white.withValues(alpha: 0.07)
                : const Color(0x406C6FFF), // light mode purple-ish tint
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  SizedBox(
                    width: 72,
                    height: 72,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 68,
                          height: 68,
                          child: CircularProgressIndicator(
                            value: .72,
                            strokeWidth: 6,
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
                              style: GoogleFonts.plusJakartaSans(
                                color: context.textPrimary,
                                fontSize: 20,
                                height: 1,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '/ 100',
                              style: GoogleFonts.plusJakartaSans(
                                color: context.textSecondary,
                                fontSize: 9,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 18),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'OI PROTECTION SCORE',
                          style: GoogleFonts.plusJakartaSans(
                            color: const Color(0xFF475569),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.88,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Good, but gaps exist',
                          style: GoogleFonts.plusJakartaSans(
                            color: context.textPrimary,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "You're missing critical illness and\n"
                          "accident cover.",
                          style: GoogleFonts.inter(
                            color: context.textSecondary,
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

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
                padding: const EdgeInsets.symmetric(
                  horizontal: 17,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: context.isDark
                        ? AppColors.skyblue
                        : AppColors.grayLight, // #6C6FFF4D
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "See what's missing",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.isDark
                            ? AppColors.orange
                            : AppColors.purple,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: context.accent,
                      size: 18,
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
    final isDark = context.isDark;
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
                      style: GoogleFonts.plusJakartaSans(
                        color: isDark
                            ? AppColors.slateGray
                            : const Color(0x406C6FFF),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: .8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Plans Worth a Look',
                      style: GoogleFonts.plusJakartaSans(
                        color: context.textPrimary,
                        fontSize: 18,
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
                    border: Border.all(
                      color: isDark
                          ? AppColors.darkNavy.withValues(alpha: 45)
                          : const Color(0x406C6FFF),
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Get a quote',
                        style: GoogleFonts.plusJakartaSans(
                          color: isDark
                              ? AppColors.orange
                              : const Color(0x406C6FFF),
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: isDark
                            ? AppColors.orange
                            : const Color(0x406C6FFF),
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
                style: GoogleFonts.plusJakartaSans(
                  color: isDark ? AppColors.slateGray : AppColors.whiteOffTone,
                  fontSize: 11,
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

  Widget _sahayCard() {
    final isDark = context.isDark;

    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 14, 17, 0),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 238),
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    AppColors.darkNavy.withValues(alpha: 0.095),
                    AppColors.darkNavy,
                  ]
                : [Color(0xFFFFFFFF), Color(0xFF6C6FFF)],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark ? AppColors.cyanBlue40 : const Color(0x406C6FFF),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ================= HEADER =================
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF19A9F5), Color(0xFF836BFF)],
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
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ask Sahay',
                        style: GoogleFonts.plusJakartaSans(
                          color: isDark
                              ? const Color(0xFFF5F7FC)
                              : const Color(0xFF171A2E),
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          height: 1.1,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        'Your policy explainer, trained on your covers',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.plusJakartaSans(
                          color: isDark
                              ? const Color(0xFF9BAFC0)
                              : const Color(0xFF4F5368),
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 17),

            // ================= QUESTION 1 =================
            _question(
              'Explain my health policy',
              isDark: isDark,
              onTap: widget.onSahayTap ?? () {},
            ),

            const SizedBox(height: 8),

            // ================= QUESTION 2 =================
            _question(
              'Am I over-insured?',
              isDark: isDark,
              onTap: widget.onSahayTap ?? () {},
            ),

            const SizedBox(height: 8),

            // ================= QUESTION 3 =================
            _question(
              'How much term cover do I need?',
              isDark: isDark,
              onTap: widget.onSahayTap ?? () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _question(
    String text, {
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 49,
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
        decoration: BoxDecoration(
          color: isDark
              ? AppColors.white.withValues(alpha: 0.06)
              : const Color(0x12FFFFFF),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isDark
                ? AppColors.white.withValues(alpha: 0.06)
                : const Color(0x24FFFFFF),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(
                  color: isDark
                      ? AppColors.whiteOffTone
                      : const Color(0xFF171A2E),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  height: 1.1,
                ),
              ),
            ),

            const SizedBox(width: 8),

            Icon(
              Icons.chevron_right,
              size: 24,
              color: isDark
                  ? AppColors.white.withValues(alpha: 0.10)
                  : const Color(0x24FFFFFF),
            ),
          ],
        ),
      ),
    );
  }

  Widget _expertCard() {
    return ExpertCard(
      onMeeting: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AdvisorListScreen()),
        );
      },
    );
  }

  Widget _attention() {
    final isDark = context.isDark;
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 17, 17, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ACTION NEEDED',
            style: GoogleFonts.plusJakartaSans(
              color: isDark
                  ? AppColors.slateGray
                  : AppColors.grayLight.withValues(alpha: 0.33),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: .8,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            'Needs Your Attention',
            style: GoogleFonts.plusJakartaSans(
              color: isDark
                  ? AppColors.whiteOffTone
                  : AppColors.grayLight.withValues(alpha: 0.33),
              fontSize: 18,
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
        height: 71,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: context.isDark ? AppColors.darkNavy : const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(17),
          border: Border.all(
            color: context.isDark
                ? AppColors.amberOrange20
                : const Color(0xFFF0DDBD),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            // ICON BOX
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

            // TITLE + WARNING
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.plusJakartaSans(
                      color: context.isDark
                          ? AppColors.whiteOffTone
                          : const Color(0xFFF4F1E9),
                      fontSize: 14,
                      height: 1.1,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Row(
                    children: [
                      Icon(
                        Icons.warning_amber_rounded,
                        color: context.isDark
                            ? AppColors.orangeDark
                            : const Color(0xFFF4F1E9),
                        size: 12,
                      ),

                      const SizedBox(width: 4),

                      Text(
                        warning,
                        style: GoogleFonts.inter(
                          color: context.isDark
                              ? AppColors.orangeDark
                              : const Color(0xFFF4F1E9),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ARROW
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

  Widget _quickActions() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 17, 17, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Actions',
            style: GoogleFonts.plusJakartaSans(
              color: context.isDark
                  ? AppColors.whiteOffTone
                  : const Color(0xFF9DA3AE),
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(
                child: QuickActionCard(
                  title: 'Add a Policy',
                  textcolor: AppColors.lightblue,
                  description:
                      'Scan, import via eIA or type in any existing policy to your vault.',
                  button: 'Go →',
                  bottonColor: AppColors.lightblue,
                  color: AppColors.indigoblue.withValues(alpha: 0.10),
                  iconColor: AppColors.lightblue,
                  icon: Icons.add,
                  onGo: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ClaimsHubScreen(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: QuickActionCard(
                  title: 'File a Claim',
                  textcolor: AppColors.green,
                  description:
                      'Our advisors handle all paperwork & follow-up — completely free.',
                  button: 'Go →',
                  bottonColor: AppColors.green,
                  color: AppColors.green.withValues(alpha: 0.10),
                  iconColor: AppColors.green,
                  icon: Icons.description_outlined,
                  onGo: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ClaimsHubScreen(),
                      ),
                    );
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
                  textcolor: AppColors.orangeDark,
                  description:
                      'Free call with a certified advisor. No pressure, no timer.',
                  button: 'Go →',
                  bottonColor: AppColors.orangeDark,
                  color: AppColors.orangeDark.withValues(alpha: 0.10),
                  iconColor: AppColors.orangeDark,
                  icon: Icons.phone_outlined,
                  onGo: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ClaimsHubScreen(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: QuickActionCard(
                  title: 'Get a Quote',
                  textcolor: AppColors.pink,
                  description:
                      'Compare 40+ insurers in minutes. Best price, guaranteed.',
                  button: 'Go →',
                  bottonColor: AppColors.pink,
                  color: AppColors.pink.withValues(alpha: 0.10),
                  iconColor: AppColors.pink,
                  icon: Icons.show_chart_outlined,
                  onGo: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ClaimsHubScreen(),
                      ),
                    );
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
                      style: GoogleFonts.plusJakartaSans(
                        color: context.isDark
                            ? AppColors.slateGray
                            : const Color(0xFF69748B),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: .7,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      'Watch & Learn',
                      style: GoogleFonts.plusJakartaSans(
                        color: context.isDark
                            ? AppColors.whiteOffTone
                            : const Color(0xFF11172D),
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const VideoDetailScreen(),
                    ),
                  ),
                  child: Container(
                    width: 120,
                    height: 38,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0x4D00B0FF),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.menu_book_rounded,
                          color: context.isDark
                              ? AppColors.orange
                              : const Color(0xFF11172D),
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'All videos',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.plusJakartaSans(
                            color: context.isDark
                                ? AppColors.orange
                                : const Color(0xFF11172D),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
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
            height: 194,
            child: ListView(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              children: [
                _video(
                  'HEALTH',
                  'What is a Deductible? (Plain English)',
                  '4:32',
                  imageUrl:
                      "https://res.cloudinary.com/dzsl8v8yw/image/fetch/e_vibrance:100/c_limit,w_1920/f_auto/q_auto/v2069/https://d2cazmkfw8kdtj.cloudfront.net/Tour-Images/Final/IMG-Worlds-of-Adventure-4753/1760008208926_3_2.jpg?_a=BAVAZGID0",
                ),

                const SizedBox(width: 10),

                _video(
                  'TERM LIFE',
                  'How Much Term Cover Do You Actually Need?',
                  '5:10',
                  imageUrl:
                      "https://res.cloudinary.com/dzsl8v8yw/image/fetch/e_vibrance:100/c_limit,w_1920/f_auto/q_auto/v2069/https://d2cazmkfw8kdtj.cloudfront.net/Tour-Images/Final/IMG-Worlds-of-Adventure-4753/1760008294043_3_2.jpg?_a=BAVAZGID0",
                ),

                const SizedBox(width: 10),

                _video(
                  'TERM LIFE',
                  'How Much Term Cover Do You Actually Need?',
                  '5:10',
                ),

                const SizedBox(width: 10),

                _video(
                  'TERM LIFE',
                  'How Much Term Cover Do You Actually Need?',
                  '5:10',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _video(
    String category,
    String title,
    String duration, {
    String? imageUrl,
  }) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const VideoDetailScreen()),
      ),
      child: Container(
        width: 200,
        height: 194,
        decoration: BoxDecoration(
          color: context.isDark ? AppColors.darkNavy : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(14), // was 14
          // border: Border.all(
          //   color: context.isDark
          //       ? const Color(0xFF164A68)
          //       : const Color(0xFFD0D2E8),
          //   width: 1,
          // ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= IMAGE =================
            SizedBox(
              height: 110,
              width: 200,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (imageUrl != null)
                    Image.network(
                      imageUrl,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    )
                  else
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      color: context.isDark
                          ? AppColors.grayLight
                          : const Color(0xFFD7D7DD),
                    ),

                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.20),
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
                      width: 41,
                      height: 21,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        duration,
                        style: GoogleFonts.plusJakartaSans(
                          color: AppColors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ================= CONTENT =================
            Container(
              width: 198, // was 200
              height: 82, // was 70
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(
                      color: AppColors.orange,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      height: 15 / 10,
                      letterSpacing: 0.5,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Expanded(
                    child: Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.plusJakartaSans(
                        color: context.isDark
                            ? AppColors.white
                            : const Color(0xFF11172D),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        height: 16.9 / 13,
                        letterSpacing: 0,
                      ),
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

  Widget _family() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 17, 17, 0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(17, 15, 17, 14),
        decoration: BoxDecoration(
          color: context.isDark ? AppColors.darkNavy : const Color(0xFFF0F1FF),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: context.isDark
                ? AppColors.white.withValues(alpha: .07)
                : const Color(0xFFD0D2E8),
            width: 1,
          ),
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
                      style: GoogleFonts.plusJakartaSans(
                        color: context.isDark
                            ? AppColors.slateGray
                            : const Color(0xFF69748B),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: .8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Your Family',
                      style: GoogleFonts.plusJakartaSans(
                        color: context.isDark
                            ? AppColors.white
                            : const Color(0xFF11172D),
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                Icon(
                  Icons.people_alt_sharp,
                  color: context.isDark
                      ? AppColors.slateGray
                      : const Color(0xFF69748B),
                  size: 18,
                ),
                const SizedBox(width: 5),
                Text(
                  '4 members',
                  style: GoogleFonts.inter(
                    color: context.isDark
                        ? AppColors.grayLight
                        : const Color(0xFF69748B),
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            _member(
              'Arjun Sharma',
              'You · 4 policies',
              'Covered',
              true,
              Icons.person,
              imageUrl: 'assets/image/man.png',
            ),

            _member(
              'Priya Sharma',
              'Spouse · 34 yrs',
              'Covered',
              true,
              Icons.person_2,
              imageUrl: 'assets/image/aura.png',
            ),

            _member(
              'Rohan Sharma',
              'Son · 8 yrs',
              'Covered',
              true,
              Icons.child_care,
               imageUrl: 'assets/image/man.png',
            ),

            _member(
              'Meena Sharma',
              'Mother · 62 yrs',
              'At risk',
              false,
              Icons.person_outline,
               imageUrl: 'assets/image/aura.png',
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
    IconData icon, {
    String? imageUrl,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: context.isDark
                  ? const Color(0xFF164A68)
                  : const Color(0xFFE0E2EE),
              borderRadius: BorderRadius.circular(12),
            ),
            clipBehavior: Clip.antiAlias,
            child: imageUrl != null
                ? Image.asset(
                    imageUrl,
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,

                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        icon,
                        color: context.isDark
                            ? const Color(0xFF9BAFC0)
                            : const Color(0xFF7B8498),
                        size: 22,
                      );
                    },
                  )
                : Icon(
                    icon,
                    color: context.isDark
                        ? const Color(0xFF9BAFC0)
                        : const Color(0xFF7B8498),
                    size: 22,
                  ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    color: context.isDark
                        ? AppColors.whiteOffTone
                        : const Color(0xFF11172D),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  relation,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    color: context.isDark
                        ? AppColors.grayLight
                        : const Color(0xFF69748B),
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: covered
                  ? AppColors.green.withValues(alpha: 0.10) 
                  :  AppColors.red.withValues(alpha: .12),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              status,
              style: GoogleFonts.plusJakartaSans(
                color: covered
                    ? const Color(0xFF22C55E)
                    : const Color(0xFFFF4D5D),
                fontSize: 11,
                fontWeight: FontWeight.w700,
                height: 16.5 / 11, // line-height 16.5px
                letterSpacing: 0.33,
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
      height: 115,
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
    final isDark = context.isDark;
    return Container(
      width: 90,
      height: 113,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkNavy : AppColors.black,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? AppColors.slateGray.withValues(alpha: 0.20)
              : AppColors.black,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(widget.emoji, style: const TextStyle(fontSize: 27, height: 1)),

          const SizedBox(height: 15),

          Text(
            widget.title,
            textAlign: TextAlign.center,
            style: GoogleFonts.plusJakartaSans(
              color: isDark ? AppColors.grayLight : AppColors.black,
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
    final isDark = context.isDark;
    return Container(
      width: 90,
      height: 113,
      padding: const EdgeInsets.fromLTRB(8, 9, 8, 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.deepnavypurple : AppColors.whiteOffTone,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.indigoblue : AppColors.whiteOffTone,
          width: 1,
        ),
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
                  style: GoogleFonts.plusJakartaSans(
                    color: isDark ? AppColors.white : AppColors.whiteOffTone,
                    fontSize: 12,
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
              style: GoogleFonts.plusJakartaSans(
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
                color: isDark
                    ? AppColors.lightblue
                    : AppColors.grayLight.withValues(alpha: 0.33),
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Text(
                'Get Quote →',
                style: GoogleFonts.plusJakartaSans(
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
