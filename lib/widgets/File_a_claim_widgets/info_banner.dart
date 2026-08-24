import 'package:flutter/material.dart';
import 'package:oneinsure/theme/app_theme.dart';

enum BannerTone { neutral, warning, danger }

/// Rounded info strip, e.g. "Your progress is auto-saved...",
/// the FIR warning, or "Still abroad? Call our 24x7 travel assistance".
class InfoBanner extends StatelessWidget {
  final String text;
  final String? icon;
  final BannerTone tone;
  final VoidCallback? onTap;

  const InfoBanner({
    super.key,
    required this.text,
    this.icon,
    this.tone = BannerTone.neutral,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    late Color bg;
    late Color fg;
    switch (tone) {
      case BannerTone.warning:
        bg = AppTheme.warningBg;
        fg = const Color(0xFF8A5A00);
        break;
      case BannerTone.danger:
        bg = AppTheme.dangerBg;
        fg = AppTheme.danger;
        break;
      case BannerTone.neutral:
        bg = context.chipBg;
        fg = context.textSecondary;
        break;
    }

    final content = Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            Text(icon!, style: const TextStyle(fontSize: 16)),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: fg, fontSize: 14.5, fontWeight: FontWeight.w600, height: 1.4),
            ),
          ),
        ],
      ),
    );

    if (onTap == null) return content;
    return InkWell(borderRadius: BorderRadius.circular(16), onTap: onTap, child: content);
  }
}
