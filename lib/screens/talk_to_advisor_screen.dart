import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oneinsure/data/mock_advisors.dart';
import 'package:oneinsure/models/advisor.dart';
import 'package:oneinsure/screens/chat_screen.dart';
import 'package:oneinsure/screens/call_screen.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/appcolor.dart';
import 'package:oneinsure/widgets/customappbarwidget.dart';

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
      appBar: CustomAppBarWidget(
        title: 'Talk to an Advisor',
        onBack: () => Navigator.pop(context),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                children: [
                  const SizedBox(height: 16),
                  _freeCard(context),
                  const SizedBox(height: 16),
                  _hurryCard(context),
                  const SizedBox(height: 24),
                  _sectionLabel(context, 'SPECIALISATION'),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 32,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: specialisations.map((s) {
                        final label = s[0] as String;
                        final emoji = s[1];
                        return _Chip(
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
                    height: 32,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: languages.map((lang) {
                        return _Chip(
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

  // ---------- Section label ("SPECIALISATION" / "LANGUAGE") ----------
  Widget _sectionLabel(BuildContext context, String text) {
    return Text(
      text,
      style: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w700,
        fontSize: 11,
        height: 16.5 / 11,
        letterSpacing: 0.88,
        color: context.isDark ? AppColors.slateGray : AppColors.slateGray,
      ),
    );
  }

  // ---------- "Every conversation is free." card ----------
  Widget _freeCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.darkolivegreen, AppColors.deepgreenblack],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.green.withValues(alpha: 0.15),
          width: 1,
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Every conversation is free.',
            style: GoogleFonts.plusJakartaSans(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              height: 22.5 / 15,
              color: const Color(0xFFF1F5F9),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'No wallet. No timer. We only earn if you ever buy or renew a '
            'policy — and only with your consent.',
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w400,
              fontSize: 13,
              height: 19.5 / 13,
              color: const Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- "In a hurry?" card ----------
  Widget _hurryCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.isDark ? AppColors.darkblue : AppColors.darkblue,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.isDark
              ? AppColors.white.withValues(alpha: 0.07)
              : AppColors.deepgreenblack.withValues(alpha: 0.15),
          width: 1,
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text('⚡', style: TextStyle(fontSize: 18)),
              SizedBox(width: 8),
              Text(
                'In a hurry?',
                style: GoogleFonts.plusJakartaSans(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: context.isDark
                      ? AppColors.whiteOffTone
                      : AppColors.whiteOffTone,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Connect instantly with the next available advisor — no '
            'booking needed.',
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w400,
              fontSize: 13,
              height: 19.5 / 13,
              color: context.isDark ? AppColors.grayLight : AppColors.grayLight,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 45,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.orange, AppColors.orangeDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChatScreen(advisor: mockAdvisors.first),
                      ),
                    );
                  },
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(20, 12, 20, 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.flash_on_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Instant Connect',
                          style: GoogleFonts.plusJakartaSans(
                            color: context.isDark
                                ? AppColors.white
                                : AppColors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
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

class _Chip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String? emoji;

  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.emoji,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: 10),
        padding: EdgeInsets.fromLTRB(14, 6, 14, 6),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.lightblue
              : context.isDark
              ? AppColors.darknavyblue
              : AppColors.whiteOffTone,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected
                ? AppColors.lightblue
                : context.isDark
                ? AppColors.white.withValues(alpha: 0.07)
                : AppColors.grayLight,
          ),
        ),
        child: Text(
          emoji != null ? '$emoji $label' : label,
          style: GoogleFonts.plusJakartaSans(
            color: selected ? Colors.white : context.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class AdvisorCard extends StatelessWidget {
  final Advisor advisor;

  const AdvisorCard({super.key, required this.advisor});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.isDark ? AppColors.darkblue : AppColors.darkblue,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.isDark
              ? AppColors.white.withValues(alpha: 0.07)
              : AppColors.white.withValues(alpha: 0.07),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _avatar(context),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      advisor.name,
                      style: GoogleFonts.plusJakartaSans(
                        color: context.isDark
                            ? AppColors.white
                            : AppColors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      advisor.role.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        color: context.isDark
                            ? AppColors.slateGray
                            : AppColors.slateGray,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),

                    const SizedBox(height: 7),

                    Row(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          color: context.isDark
                              ? AppColors.orange
                              : AppColors.orange,
                          size: 12,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${advisor.rating}',
                          style: GoogleFonts.plusJakartaSans(
                            color: context.isDark
                                ? AppColors.whiteOffTone
                                : AppColors.whiteOffTone,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          ' (${advisor.reviews})',
                          style: GoogleFonts.inter(
                            color: context.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          '  ·  ${advisor.years} yrs',
                          style: GoogleFonts.inter(
                            color: context.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: advisor.languages
                .map((lang) => _LanguagePill(label: lang))
                .toList(),
          ),

          const SizedBox(height: 14),

          advisor.bookOnly ? _bookSlotButton(context) : _actionsRow(context),
        ],
      ),
    );
  }

  Widget _avatar(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: context.isDark
                ? AppColors.deepnavypurple
                : AppColors.deepnavypurple,
            borderRadius: BorderRadius.circular(17),
            image: advisor.assetImage != null
                ? DecorationImage(
                    image: AssetImage(advisor.assetImage!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: advisor.assetImage == null
              ? Center(
                  child: Text(
                    advisor.initials,
                    style: GoogleFonts.plusJakartaSans(
                      color: context.isDark ? AppColors.white : AppColors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                )
              : null,
        ),
        Positioned(
          right: 2,
          bottom: 2,
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: advisor.online
                  ? const Color(0xFF19C96B)
                  : context.textSecondary.withOpacity(0.4),
              border: Border.all(color: context.card, width: 2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _actionsRow(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: SizedBox(
            height: 46,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatScreen(advisor: advisor),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: context.isDark
                    ? AppColors.lightblue
                    : AppColors.lightblue,
                foregroundColor: context.onAccent,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.chat_bubble_outline_rounded, size: 16),
              label: Text(
                'Chat',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _squareIconButton(
            context,
            icon: Icons.call_outlined,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CallScreen(advisor: advisor, isVideo: false),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _squareIconButton(
            context,
            icon: Icons.videocam_outlined,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CallScreen(advisor: advisor, isVideo: true),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _squareIconButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      height: 46,
      child: Container(
        decoration: BoxDecoration(
          color: context.isDark
              ? AppColors.darknavyblue
              : AppColors.darknavyblue,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppColors.white.withValues(alpha: 0.07),
            width: 1,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onTap,
            child: Icon(
              icon,
              color: context.isDark
                  ? AppColors.whiteOffTone
                  : AppColors.whiteOffTone,
              size: 21,
            ),
          ),
        ),
      ),
    );
  }

  Widget _bookSlotButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: Container(
        decoration: BoxDecoration(
          color: context.isDark
              ? AppColors.darknavyblue
              : AppColors.darknavyblue,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppColors.white.withValues(alpha: 0.07),
            width: 1,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: context.isDark
                      ? AppColors.whiteOffTone
                      : AppColors.whiteOffTone,
                  size: 20,
                ),
                const SizedBox(width: 5),
                Text(
                  'Book a Slot',
                  style: GoogleFonts.plusJakartaSans(
                    color: context.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguagePill extends StatelessWidget {
  final String label;

  const _LanguagePill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: context.isDark ? AppColors.darknavyblue : AppColors.darknavyblue,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.isDark
              ? AppColors.white.withValues(alpha: 0.07)
              : AppColors.white.withValues(alpha: 0.07),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          color: context.isDark ? AppColors.grayLight : AppColors.grayLight,
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
