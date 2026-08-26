import 'package:flutter/material.dart';
import 'package:oneinsure/screens/adviso_rlist_screen.dart';
import 'package:oneinsure/theme/app_theme.dart';


class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget title;
  final double toolbarHeight;
  final double titleSpacing;
  final bool showAdvisorButton;
  final bool showBottomDivider;

  const CustomAppBar({
    super.key,
    required this.title,
    this.toolbarHeight = 60,
    this.titleSpacing = 17,
    this.showAdvisorButton = true,
    this.showBottomDivider = false,
  });

  /// Simple text title variant (e.g. "Your Vault")
  factory CustomAppBar.simple({
    Key? key,
    required String text,
    double toolbarHeight = 72,
    double titleSpacing = 20,
    bool showBottomDivider = true,
    required BuildContext context,
  }) {
    return CustomAppBar(
      key: key,
      toolbarHeight: toolbarHeight,
      titleSpacing: titleSpacing,
      showBottomDivider: showBottomDivider,
      title: Text(
        text,
        style: TextStyle(
          color: context.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  /// Logo + brand name variant (e.g. "OneInsure")
  factory CustomAppBar.brand({
    Key? key,
    double toolbarHeight = 55,
    double titleSpacing = 17,
    required BuildContext context,
  }) {
    return CustomAppBar(
      key: key,
      toolbarHeight: toolbarHeight,
      titleSpacing: titleSpacing,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 29,
            height: 29,
            decoration: BoxDecoration(
              color: context.accent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.lightbulb_outline_rounded,
              color: Colors.white,
              size: 19,
            ),
          ),
          const SizedBox(width: 8),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'One',
                  style: TextStyle(
                    color: context.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextSpan(
                  text: 'Insure',
                  style: TextStyle(
                    color: context.accent,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      toolbarHeight: toolbarHeight,
      titleSpacing: titleSpacing,
      title: title,
      actions: showAdvisorButton
          ? [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: _AdvisorButton(),
              ),
            ]
          : null,
      bottom: showBottomDivider
          ? PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(
                height: 1,
                color: Colors.white.withOpacity(0.10),
              ),
            )
          : null,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
        toolbarHeight + (showBottomDivider ? 1 : 0),
      );
}

class _AdvisorButton extends StatelessWidget {
  const _AdvisorButton();

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const AdvisorListScreen()),
      ),
      icon: Icon(
        Icons.phone_outlined,
        color: context.textPrimary,
        size: 19,
      ),
      label: Text(
        'Talk to advisor',
        style: TextStyle(
          color: context.textPrimary,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: context.isDark
            ? const Color(0xFF141E35) // Dark
            : const Color(0xFFE9EEF5), // Light
        elevation: 0,
        minimumSize: Size.zero,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: Colors.white.withOpacity(0.12)),
        ),
      ),
    );
  }
}