import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/appcolor.dart';

class OneInsureLogo extends StatelessWidget {
  const OneInsureLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: LinearGradient(
              colors: [AppColors.lightPurple, AppColors.blueLight],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Icon(
            Icons.vpn_key_rounded,
            color: AppColors.white,
            size: 22,
          ),
        ),
        const SizedBox(width: 12),
        RichText(
          text: TextSpan(
            style: GoogleFonts.plusJakartaSans(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: context.isDark ? AppColors.white : AppColors.black,
            ),
            children: [
              const TextSpan(text: 'One'),
              TextSpan(
                text: 'Insure',
                style: TextStyle(color: context.accent),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 3-segment step progress bar used across onboarding screens.
/// Active step is tall; completed/upcoming steps are short — animated.
class StepProgressBar extends StatefulWidget {
  final int totalSteps;
  final int currentStep; // 1-indexed

  const StepProgressBar({
    super.key,
    this.totalSteps = 3,
    required this.currentStep,
  });

  @override
  State<StepProgressBar> createState() => _StepProgressBarState();
}

class _StepProgressBarState extends State<StepProgressBar> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(widget.totalSteps, (i) {
        final isActive = i == widget.currentStep - 1;
        final isFilled = i < widget.currentStep;
        return Flexible(
          flex: isActive ? 2 : 1,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            margin: EdgeInsets.only(right: i == widget.totalSteps - 1 ? 0 : 8),
            height: 6,
            decoration: BoxDecoration(
              color: isFilled ? context.accent : context.cardBorder,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        );
      }),
    );
  }
}

/// Full-width primary CTA button with optional trailing icon.
class PrimaryButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool filled;

  const PrimaryButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.filled = true,
  });

  bool get _enabled => onPressed != null;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      width: double.infinity,
      height: 58,
      decoration: BoxDecoration(
        color: _enabled
            ? context.accent
            : (context.isDark
                  ? AppColors.darknavyblue
                  : AppColors.whiteOffTone),
        borderRadius: BorderRadius.circular(16),
        border: _enabled
            ? null
            : Border.all(
                color: context.isDark
                    ? AppColors.slateGray
                    : AppColors.grayLight,
              ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: _enabled
                      ? (context.isDark ? AppColors.black : AppColors.white)
                      : (context.isDark
                            ? AppColors.slateGray
                            : AppColors.grayLight),
                ),
              ),
              if (icon != null && _enabled) ...[
                const SizedBox(width: 8),
                Icon(
                  icon,
                  size: 18,
                  color: context.isDark ? AppColors.black : AppColors.white,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Rounded info/notice banner with a leading emoji or icon.
class InfoBanner extends StatelessWidget {
  final String emoji;
  final String text;
  final bool highlighted; // e.g. amber "demo" banner in dark theme

  const InfoBanner({
    super.key,
    required this.emoji,
    required this.text,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: highlighted
            ? context.accent.withOpacity(context.isDark ? 0.12 : 0.10)
            : context.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: highlighted
              ? context.accent.withOpacity(0.4)
              : context.cardBorder,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.plusJakartaSans(
                color: highlighted ? context.accent : context.textSecondary,
                fontSize: 13.5,
                height: 1.4,
                fontWeight: highlighted ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Generic bordered section card wrapper reused across screens.
class SectionCard extends StatelessWidget {
  final List<Widget> children;
  final bool highlightBorder;
  final EdgeInsetsGeometry padding;

  const SectionCard({
    super.key,
    required this.children,
    this.highlightBorder = false,
    this.padding = const EdgeInsets.all(18),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: highlightBorder
              ? context.accent.withOpacity(0.5)
              : context.cardBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

/// Small rounded status/label badge, e.g. "Active", "Expiring Soon".
class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const StatusBadge({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 6, 10, 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// Horizontally scrollable row of filter chips (single-select).
class FilterChipsRow extends StatelessWidget {
  final List<String> options;
  final Map<String, String>? emojiMap; // optional leading emoji per option
  final String selected;
  final ValueChanged<String> onSelected;

  const FilterChipsRow({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
    this.emojiMap,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: options.asMap().entries.map((e) {
          final option = e.value;
          final isSelected = option == selected;
          return GestureDetector(
            onTap: () => onSelected(option),
            child: Container(
              height: 42,
              margin: EdgeInsets.only(
                right: e.key < options.length - 1 ? 10 : 0,
              ),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                color: isSelected ? context.accent : context.card,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: isSelected ? context.accent : context.cardBorder,
                ),
              ),
              child: Text(
                emojiMap != null && emojiMap![option] != null
                    ? '${emojiMap![option]}  $option'
                    : option,
                style: GoogleFonts.plusJakartaSans(
                  color: isSelected ? AppColors.white : context.textSecondary,
                  fontWeight: FontWeight.w600,
                  fontSize: 13.5,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// Standard iOS/Android style switch row: label + Switch, themed.
class ToggleRow extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const ToggleRow({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              color: context.isDark ? AppColors.white : AppColors.black,
              fontSize: 15,
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: context.isDark ? AppColors.black : AppColors.white,
            activeTrackColor: context.accent,
            inactiveThumbColor: AppColors.white,
            inactiveTrackColor: context.cardBorder,
          ),
        ],
      ),
    );
  }
}

/// Themed rounded text field used for name / phone / date inputs.
class AppTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final Widget? prefix;
  final TextInputType keyboardType;
  final bool readOnly;
  final VoidCallback? onTap;
  final int? maxLength;
  final bool highlighted;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;

  const AppTextField({
    super.key,
    this.controller,
    required this.hint,
    this.prefix,
    this.keyboardType = TextInputType.text,
    this.readOnly = false,
    this.onTap,
    this.maxLength,
    this.highlighted = false,
    this.inputFormatters,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: highlighted ? context.accent : context.cardBorder,
          width: highlighted ? 1.5 : 1.0,
        ),
      ),
      child: Row(
        children: [
          if (prefix != null) ...[
            const SizedBox(width: 16),
            prefix!,
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              width: 1,
              height: 24,
              color: context.cardBorder,
            ),
          ] else
            const SizedBox(width: 16),

          Expanded(
            child: TextField(
              controller: controller,
              readOnly: readOnly,
              onTap: onTap,
              onChanged: onChanged,
              keyboardType: keyboardType,
              maxLength: maxLength,
              inputFormatters: inputFormatters,
              style: GoogleFonts.plusJakartaSans(
                color: context.isDark ? AppColors.white : AppColors.black,
                fontSize: 16,
              ),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: GoogleFonts.plusJakartaSans(
                  color: context.textSecondary,
                ),
                border: InputBorder.none,
                counterText: '',
                contentPadding: const EdgeInsets.symmetric(vertical: 18),
              ),
            ),
          ),

          const SizedBox(width: 16),
        ],
      ),
    );
  }
}
