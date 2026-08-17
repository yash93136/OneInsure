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
    return Container(
      height: 109,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(25, 17, 25, 15),
      decoration: BoxDecoration(
        color: context.isDark
            ? const Color(0xFF14210D)
            : const Color(0xFFF1F6EA),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.isDark
              ? const Color(0xFF28551C)
              : const Color(0xFFD6E7CA),
        ),
      ),
      child: Stack(
        children: [
          // ----------------------------------------------------
          // TITLE + DESCRIPTION
          // ----------------------------------------------------
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Talk to an Expert',
                style: TextStyle(
                  color: context.isDark
                      ? const Color(0xFFF4F6F4)
                      : const Color(0xFF171A2E),
                  fontSize: 14,
                  height: 1.1,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Free consultation. No pressure, no wallet\n'
                'needed.',
                style: TextStyle(
                  color: context.isDark
                      ? const Color(0xFF9EADBE)
                      : const Color(0xFF6E7180),
                  fontSize: 11,
                  height: 1.45,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),

          // ----------------------------------------------------
          // HANDSHAKE
          // ----------------------------------------------------
          const Positioned(
            right: 0,
            top: 1,
            child: Text('🤝', style: TextStyle(fontSize: 34)),
          ),

          // ----------------------------------------------------
          // TAP TO LEARN
          // ----------------------------------------------------
          Positioned(
            right: 0,
            bottom: 0,
            child: Text(
              'tap to learn more',
              style: TextStyle(
                color: context.isDark
                    ? const Color(0xFF53645A)
                    : const Color(0xFF8B9286),
                fontSize: 7,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BACK
  // ============================================================

  Widget _backCard(BuildContext context) {
    return Container(
      height: 109,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(25, 13, 25, 12),
      decoration: BoxDecoration(
        color: context.isDark
            ? const Color(0xFF14210D)
            : const Color(0xFFF1F6EA),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.isDark
              ? const Color(0xFF28551C)
              : const Color(0xFFD6E7CA),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --------------------------------------------------
          // TITLE
          // --------------------------------------------------
          Text(
            "Why it's free",
            style: TextStyle(
              color: context.isDark
                  ? const Color(0xFF20C56A)
                  : const Color(0xFF159A4C),
              fontSize: 15,
              height: 1,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 6),

          // --------------------------------------------------
          // DESCRIPTION
          // --------------------------------------------------
          Expanded(
            child: Text(
              'We only earn a commission if you buy a policy through '
              'us — and only with your consent. Every conversation '
              'is free, no timer, no pressure.',
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: context.isDark
                    ? const Color(0xFF9EADBE)
                    : const Color(0xFF6E7180),
                fontSize: 9,
                height: 1.25,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),

          const SizedBox(height: 5),

          // --------------------------------------------------
          // REQUEST MEETING
          // --------------------------------------------------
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
