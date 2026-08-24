import 'package:flutter/material.dart';
import 'package:oneinsure/theme/app_theme.dart';

enum ClaimStatus { submitted, underReview, approved, settled }

class StatusBadge extends StatelessWidget {
  final ClaimStatus status;
  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    late Color bg;
    late Color fg;
    late String label;
    switch (status) {
      case ClaimStatus.underReview:
        bg = AppTheme.warningBg;
        fg = AppTheme.warning;
        label = 'Under Review';
        break;
      case ClaimStatus.approved:
        bg = context.accentDim;
        fg = context.accent;
        label = 'Approved';
        break;
      case ClaimStatus.settled:
        bg = AppTheme.successBg;
        fg = AppTheme.success;
        label = 'Settled';
        break;
      case ClaimStatus.submitted:
        bg = context.chipBg;
        fg = context.textSecondary;
        label = 'Submitted';
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(color: fg, fontWeight: FontWeight.w700, fontSize: 13),
      ),
    );
  }
}
