import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/appcolor.dart';

class ExpertCard extends StatefulWidget {
  final VoidCallback onMeeting;

  const ExpertCard({super.key, required this.onMeeting});

  @override
  State<ExpertCard> createState() => _ExpertCardState();
}

class _ExpertCardState extends State<ExpertCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flipCard() {
    if (_controller.isAnimating) return;

    if (_controller.value < 0.5) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 20, 15, 0),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _flipCard,
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            final value = _animation.value;

            final angle = value * math.pi;

            final showFront = value < 0.5;

            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.0015)
                ..rotateY(angle),
              child: showFront
                  ? _frontCard(context)
                  : Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()..rotateY(math.pi),
                      child: _backCard(context),
                    ),
            );
          },
        ),
      ),
    );
  }

  // ============================================================
  // SHARED DECORATION (matches Figma spec)
  // ============================================================

  BoxDecoration _cardDecoration(bool isDark) {
    return BoxDecoration(
      gradient: isDark
          ? LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.darkolivegreen, AppColors.deepolivegreen],
            )
          : const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFFFFFF), Color(0xFF6C6FFF)],
            ),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: isDark
            ? const Color(0x2622C55E) // #22C55E26
            : const Color(0xFFC9CAE8),
        width: 1,
      ),
    );
  }

  // ============================================================
  // FRONT
  // ============================================================

  Widget _frontCard(BuildContext context) {
    final isDark = context.isDark;

    return Container(
      height: 148,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(35, 40, 35, 35),
      decoration: _cardDecoration(isDark),
      child: Stack(
        children: [
          // ================= TITLE + DESCRIPTION =================
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Talk to an Expert',
                style: GoogleFonts.plusJakartaSans(
                  color: isDark
                      ? const Color(0xFFF1F5F9)
                      : const Color(0xFF11172D),
                  fontSize: 15,
                  height: 19.5 / 15,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                isDark
                    ? 'Free consultation. No pressure, no wallet\nneeded.'
                    : 'Free · No pressure · No wallet needed',
                style: GoogleFonts.inter(
                  color: isDark
                      ? const Color(0xFF94A3B8)
                      : const Color(0xFF526078),
                  fontSize: 12,
                  height: 18 / 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),

          // ================= HANDSHAKE =================
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: SizedBox(
              width: 70,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      '🤝',
                      style: TextStyle(
                        fontSize: 40,
                        height: 0.0,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'tap to learn more',
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        color: isDark
                            ? AppColors.charcoalGray
                            : const Color(0xFF94A2BC),
                        fontSize: 10,
                        height: 3.9,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _backCard(BuildContext context) {
    final isDark = context.isDark;

    return Container(
      height: 148,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
      decoration: _cardDecoration(isDark),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Why it's free",
            style: GoogleFonts.plusJakartaSans(
              color: isDark
                  ? const Color(0xFF22C55E)
                  : const Color(0xFF159A4C),
              fontSize: 14,
              height: 21 / 14,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 6),

          Expanded(
            child: Text(
              'We only earn a commission if you buy a policy through '
              'us — and only with your consent. Every conversation '
              'is free, no timer, no pressure.',
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                color: isDark
                    ? const Color(0xFF94A3B8)
                    : const Color(0xFF526078),
                fontSize: 12,
                height: 18 / 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),

          

          GestureDetector(
            onTap: widget.onMeeting,
            child: Container(
              width: double.infinity,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF22C55E),
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Text(
                'Request a Meeting →',
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white,
                  fontSize: 13,
                  height: 19.5 / 13,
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