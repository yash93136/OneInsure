import 'package:flutter/material.dart';
import 'package:oneinsure/theme/app_theme.dart';

/// Wrap of pill chips, e.g. "Reason for Hospitalisation":
/// Accident / Planned Surgery / Sudden Illness / Maternity / Other
class ChipSelector extends StatelessWidget {
  final List<String> options;
  final String? selected;
  final ValueChanged<String> onSelected;

  const ChipSelector({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: options.map((o) {
        final isSelected = o == selected;
        return InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () => onSelected(o),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? context.accentDim : context.card,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: isSelected ? context.accent : context.cardBorder,
                width: isSelected ? 1.6 : 1,
              ),
            ),
            child: Text(
              o,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: isSelected ? context.accent : context.textPrimary,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
