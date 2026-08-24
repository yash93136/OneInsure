import 'package:flutter/material.dart';
import 'package:oneinsure/theme/app_theme.dart';

/// Two-segment Yes/No toggle used for "Is an FIR filed?".
class YesNoToggle extends StatelessWidget {
  final bool? value;
  final ValueChanged<bool> onChanged;

  const YesNoToggle({super.key, required this.value, required this.onChanged});

  Widget _segment(BuildContext context, String label, bool isYes) {
    final selected = value == isYes;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => onChanged(isYes),
        child: Container(
          height: 56,
          alignment: Alignment.center,
          margin: EdgeInsets.only(left: isYes ? 6 : 0, right: isYes ? 0 : 6),
          decoration: BoxDecoration(
            color: selected ? context.accentDim : context.card,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? context.accent : context.cardBorder,
              width: selected ? 1.6 : 1, 
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: selected ? context.accent : context.textPrimary,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _segment(context, 'Yes', true),
        _segment(context, 'No', false),
      ],
    );
  }
}
