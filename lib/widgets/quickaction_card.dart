import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/appcolor.dart';

class QuickActionCard extends StatefulWidget {
  final String title;
  final String description;
  final String button;
  final Color textcolor;
  final Color color;
  final Color? iconColor;
  final Color bottonColor;
  
  final IconData icon;
  final VoidCallback onGo;

  const QuickActionCard({
    super.key,
    required this.title,
    required this.description,
    required this.button,
    required this.color,
    this.iconColor,
    required this.bottonColor,
    required this.textcolor,
    required this.icon,
    required this.onGo,
  });

  @override
  State<QuickActionCard> createState() => _QuickActionCardState();
}

class _QuickActionCardState extends State<QuickActionCard>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  bool get isFlipped => (_controller?.value ?? 0) >= 0.5;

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
    _controller?.dispose();
    super.dispose();
  }

  void _flip() {
    if (_controller == null || _controller!.isAnimating) return;
    if (_controller!.value < 0.5) {
      _controller!.forward();
    } else {
      _controller!.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _flip,
      child: AnimatedBuilder(
        animation: _controller!,
        builder: (context, child) {
          final value = _controller!.value;

          // Front: 0 -> 90 degree
          // Back : 90 -> 180 degree
          final angle = value * math.pi;

          final showingFront = value < 0.5;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.0015)
              ..rotateY(angle),
            child: showingFront
                ? _buildFront(context)
                : Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..rotateY(math.pi),
                    child: _buildBack(context),
                  ),
          );
        },
      ),
    );
  }

  // ============================================================
  // FRONT
  // ============================================================

  Widget _buildFront(BuildContext context) {
    final Color iconTint = widget.iconColor ?? widget.color;

    return Container(
      height: 145,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(17, 17, 17, 15),
      decoration: BoxDecoration(
        color: context.isDark ? AppColors.darkNavy : context.card,
        borderRadius: BorderRadius.circular(17),
        border: context.isDark
            ? const Border(top: BorderSide(color: Color(0x12FFFFFF), width: 1))
            : Border.all(color: context.cardBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconTint.withOpacity(.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(widget.icon, color: iconTint, size: 27),
          ),
          const Spacer(),
          Text(
            widget.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: context.textPrimary,
              fontSize: 14,
              height: 1.1,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BACK
  // ============================================================

  Widget _buildBack(BuildContext context) {
    return Container(
      height: 145,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(17, 17, 17, 14),
      decoration: BoxDecoration(
        color: widget.color,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TITLE
          Text(
            widget.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style:  TextStyle(
              color: widget.textcolor,
              fontSize: 14,
              height: 1.1,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 8),

          // DESCRIPTION
          Expanded(
            child: Text(
              widget.description,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                color: AppColors.grayLight,
                fontSize: 11,
                height: 1.35,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),

          const SizedBox(height: 6),

          // GO BUTTON
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.onGo,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                height: 35,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: widget.bottonColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  widget.button,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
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
