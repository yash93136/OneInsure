import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Floating "Sahay" AI assistant — a gradient FAB with a dismissible
/// suggestion bubble above it. Fixed blue->purple brand gradient, same in
/// both dark and light theme (matches the reference screenshots).
class SahayAssistant extends StatefulWidget {
  final String question;
  final VoidCallback? onTapAsk;

  const SahayAssistant({
    super.key,
    this.question = 'How much health cover do I actually need?',
    this.onTapAsk,
  });

  @override
  State<SahayAssistant> createState() => _SahayAssistantState();
}

class _SahayAssistantState extends State<SahayAssistant> {
  bool _bubbleVisible = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_bubbleVisible) ...[
          _bubble(context),
          const SizedBox(height: 12),
        ],
        _fab(context),
      ],
    );
  }

  Widget _bubble(BuildContext context) {
    return Container(
      width: 240,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF8B5CF6).withOpacity(0.35)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(context.isDark ? 0.3 : 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome_rounded,
                  size: 16, color: Color(0xFF8B5CF6)),
              const SizedBox(width: 6),
              Text(
                'Sahay',
                style: TextStyle(
                  color: context.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => setState(() => _bubbleVisible = false),
                child: Icon(Icons.close_rounded,
                    size: 16, color: context.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '"${widget.question}"',
            style: TextStyle(
              color: context.textPrimary,
              fontStyle: FontStyle.italic,
              fontSize: 13,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: widget.onTapAsk,
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Tap to ask',
                  style: TextStyle(
                    color: Color(0xFF8B5CF6),
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                  ),
                ),
                SizedBox(width: 4),
                Icon(Icons.arrow_forward_rounded,
                    size: 14, color: Color(0xFF8B5CF6)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _fab(BuildContext context) {
    return SizedBox(
      width: 56,
      height: 56,
      child: Material(
        shape: const CircleBorder(),
        color: Colors.transparent,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () {
            if (_bubbleVisible) {
              widget.onTapAsk?.call();
            } else {
              setState(() => _bubbleVisible = true);
            }
          },
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFF7C7CF0), Color(0xFF5B6EF5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0x668B5CF6),
                  blurRadius: 18,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: const Icon(Icons.auto_awesome_rounded,
                color: Colors.white, size: 24),
          ),
        ),
      ),
    );
  }
}
