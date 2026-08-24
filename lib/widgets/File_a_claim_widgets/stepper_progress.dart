import 'package:flutter/material.dart';
import 'package:oneinsure/theme/app_theme.dart';

/// Horizontal 4-stage progress line used on claim cards in the Claims Hub:
/// Submitted -> Under Review -> Approved -> Settled
class StepperProgress extends StatelessWidget {
  /// 0 = Submitted only, 1 = up to Under Review, 2 = up to Approved,
  /// 3 = fully Settled.
  final int filledSteps;
  static const labels = ['Submitted', 'Under Review', 'Approved', 'Settled'];

  const StepperProgress({super.key, required this.filledSteps});

  @override
  Widget build(BuildContext context) {
    final activeColor = context.accent;
    final inactiveColor = context.cardBorder;

    return Column(
      children: [
        Row(
          children: List.generate(7, (i) {
            if (i.isEven) {
              final dotIndex = i ~/ 2;
              final filled = dotIndex <= filledSteps;
              return Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: filled ? activeColor : inactiveColor,
                  shape: BoxShape.circle,
                ),
              );
            } else {
              final segmentIndex = i ~/ 2;
              final filled = segmentIndex < filledSteps;
              return Expanded(
                child: Container(
                  height: 3,
                  color: filled ? activeColor : inactiveColor,
                ),
              );
            }
          }),
        ),
        const SizedBox(height: 8),
        Row(
          children: labels
              .map(
                (l) => Expanded(
                  child: Text(
                    l,
                    style: TextStyle(fontSize: 12, color: context.textSecondary),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
