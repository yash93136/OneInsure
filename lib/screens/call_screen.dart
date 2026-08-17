import 'dart:async';
import 'package:flutter/material.dart';
import 'package:oneinsure/models/advisor.dart';
import '../theme/app_theme.dart';

class CallScreen extends StatefulWidget {
  final Advisor advisor;
  final bool isVideo;
  const CallScreen({super.key, required this.advisor, required this.isVideo});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  Timer? _timer;
  int _seconds = 0;
  bool _muted = false;
  bool _speakerOn = true;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _seconds++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _formatted {
    final m = (_seconds ~/ 60).toString().padLeft(2, '0');
    final s = (_seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final advisor = widget.advisor;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 60),
            _avatarRing(context, advisor),
            const SizedBox(height: 20),
            Text(
              advisor.name,
              style: TextStyle(
                color: context.textPrimary,
                fontWeight: FontWeight.w800,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              advisor.role,
              style: TextStyle(
                color: const Color(0xFF34C989),
                fontWeight: FontWeight.w600,
                fontSize: 12,
                letterSpacing: 0.6,
              ),
            ),
            const SizedBox(height: 16),
            _timerPill(context),
            Expanded(
              child: widget.isVideo
                  ? Padding(
                      padding: const EdgeInsets.only(right: 24, bottom: 24),
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: _selfViewCard(context),
                      ),
                    )
                  : const SizedBox(),
            ),
            _controls(context),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _avatarRing(BuildContext context, Advisor advisor) {
    return Container(
      width: 148,
      height: 148,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.accent.withOpacity(0.12),
      ),
      child: Container(
        width: 116,
        height: 116,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border:
              Border.all(color: context.accent.withOpacity(0.6), width: 2),
        ),
        child: CircleAvatar(
          backgroundColor: advisor.avatarColor,
          child: Text(
            advisor.initials,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 28,
            ),
          ),
        ),
      ),
    );
  }

  Widget _timerPill(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: context.accent.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.accent,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            _formatted,
            style: TextStyle(
              color: context.accent,
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget _selfViewCard(BuildContext context) {
    // Placeholder for the local camera preview — swap this for your
    // actual video renderer widget (e.g. from your WebRTC/video SDK).
    return Container(
      width: 130,
      height: 190,
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
      ),
      alignment: Alignment.center,
      child: Icon(Icons.person, color: context.textSecondary, size: 44),
    );
  }

  Widget _controls(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _circleButton(
          icon: _muted ? Icons.mic_off_rounded : Icons.mic_rounded,
          bg: const Color(0xFF3A3A4A),
          iconColor: Colors.white,
          onTap: () => setState(() => _muted = !_muted),
        ),
        const SizedBox(width: 24),
        _circleButton(
          icon: Icons.call_end_rounded,
          bg: const Color(0xFFEF5455),
          iconColor: Colors.white,
          glow: true,
          onTap: () => Navigator.maybePop(context),
        ),
        const SizedBox(width: 24),
        _circleButton(
          icon: Icons.volume_up_rounded,
          bg: context.accent.withOpacity(0.14),
          iconColor: context.accent,
          onTap: () => setState(() => _speakerOn = !_speakerOn),
        ),
      ],
    );
  }

  Widget _circleButton({
    required IconData icon,
    required Color bg,
    required Color iconColor,
    required VoidCallback onTap,
    bool glow = false,
  }) {
    return SizedBox(
      width: 64,
      height: 64,
      child: Material(
        color: bg,
        shape: const CircleBorder(),
        elevation: 0,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Container(
            decoration: glow
                ? BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: bg.withOpacity(0.5),
                        blurRadius: 16,
                        spreadRadius: 2,
                      ),
                    ],
                  )
                : null,
            child: Icon(icon, color: iconColor, size: 26),
          ),
        ),
      ),
    );
  }
}
