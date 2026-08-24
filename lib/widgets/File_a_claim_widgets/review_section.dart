import 'package:flutter/material.dart';
import 'package:oneinsure/theme/app_theme.dart';

/// Card used on the Review & Submit screen: caps header + "Edit" link,
/// followed by arbitrary content rows.
class ReviewSection extends StatelessWidget {
  final String header;
  final VoidCallback? onEdit;
  final Widget child;

  const ReviewSection({
    super.key,
    required this.header,
    required this.child,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                header.toUpperCase(),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                  color: context.textSecondary,
                ),
              ),
              if (onEdit != null)
                InkWell(
                  onTap: onEdit,
                  child: Text(
                    'Edit',
                    style: TextStyle(
                      color: context.accent,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

/// Label-left / bold-value-right row for claim detail rows.
class ReviewRow extends StatelessWidget {
  final String label;
  final String value;
  const ReviewRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 15.5, color: context.textSecondary)),
          Text(
            value,
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: context.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
