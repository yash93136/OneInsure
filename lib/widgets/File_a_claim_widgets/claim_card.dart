import 'package:flutter/material.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'status_badge.dart';
import 'stepper_progress.dart';

class ClaimCard extends StatelessWidget {
  final String icon;
  final String title;
  final String claimId;
  final String date;
  final ClaimStatus status;
  final int filledSteps;
  final String? settledNote;

  const ClaimCard({
    super.key,
    required this.icon,
    required this.title,
    required this.claimId,
    required this.date,
    required this.status,
    required this.filledSteps,
    this.settledNote,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: context.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: context.chipBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(icon, style: const TextStyle(fontSize: 22)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: context.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              StatusBadge(status: status),
            ],
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 62),
            child: Text(
              '$claimId · $date',
              style: TextStyle(fontSize: 14, color: context.textSecondary),
            ),
          ),
          const SizedBox(height: 20),
          StepperProgress(filledSteps: filledSteps),
          if (settledNote != null) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              decoration: BoxDecoration(
                color: AppTheme.successBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check, color: AppTheme.success, size: 20),
                  const SizedBox(width: 10),
                  Text(
                    settledNote!,
                    style: const TextStyle(
                      color: AppTheme.success,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
