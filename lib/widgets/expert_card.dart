import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:oneinsure/theme/app_theme.dart';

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
      padding: const EdgeInsets.fromLTRB(17, 14, 17, 0),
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
  // FRONT
  // ============================================================

 Widget _frontCard(BuildContext context) {
  final isDark = context.isDark;

  return Container(
    height: 120,
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
    decoration: BoxDecoration(
      color: isDark
          ? const Color(0xFF101C0B)
          : const Color(0xFFF0F1FF),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: isDark
            ? const Color(0xFF254C1C)
            : const Color(0xFFC9CAE8),
        width: 1,
      ),
    ),
    child: Stack(
      children: [
        // ================= TITLE + DESCRIPTION =================
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Talk to an Expert',
              style: TextStyle(
                color: isDark
                    ? const Color(0xFFF4F6F4)
                    : const Color(0xFF11172D),
                fontSize: 15,
                height: 1.15,
                fontWeight: FontWeight.w800,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              isDark
                  ? 'Free consultation. No pressure, no wallet\nneeded.'
                  : 'Free · No pressure · No wallet needed',
              style: TextStyle(
                color: isDark
                    ? const Color(0xFF9EADBE)
                    : const Color(0xFF526078),
                fontSize: 12,
                height: 1.3,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),

        // ================= HANDSHAKE =================
        Positioned(
          right: 0,
          top: 1,
          child: const Text(
            '🤝',
            style: TextStyle(
              fontSize: 34,
            ),
          ),
        ),

        // ================= TAP TO LEARN =================
        Positioned(
          right: 0,
          bottom: 0,
          child: Text(
            'tap to learn more',
            style: TextStyle(
              color: isDark
                  ? const Color(0xFF53645A)
                  : const Color(0xFF94A2BC),
              fontSize: 9,
              height: 1,
              fontWeight: FontWeight.w400,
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
    height: 120,
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
    decoration: BoxDecoration(
      color: isDark
          ? const Color(0xFF101C0B)
          : const Color(0xFFF0F1FF),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: isDark
            ? const Color(0xFF254C1C)
            : const Color(0xFFC9CAE8),
        width: 1,
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Why it's free",
          style: TextStyle(
            color: isDark
                ? const Color(0xFF20C56A)
                : const Color(0xFF159A4C),
            fontSize: 15,
            height: 1,
            fontWeight: FontWeight.w800,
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
            style: TextStyle(
              color: isDark
                  ? const Color(0xFF9EADBE)
                  : const Color(0xFF526078),
              fontSize: 9,
              height: 1.25,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),

        const SizedBox(height: 5),

        GestureDetector(
          onTap: widget.onMeeting,
          child: Container(
            width: double.infinity,
            height: 30,
            decoration: BoxDecoration(
              color: const Color(0xFF20C56A),
              borderRadius: BorderRadius.circular(9),
            ),
            alignment: Alignment.center,
            child: const Text(
              'Request a Meeting →',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10.5,
                height: 1,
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