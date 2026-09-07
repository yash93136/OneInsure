import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/appcolor.dart';

class CustomAppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBack;

  const CustomAppBarWidget({
    super.key,
    required this.title,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = context.isDark; // apka existing extension

    // Background / surface colors — dark vs light
    final Color bgColor = isDark ? AppColors.black : AppColors.white;
    final Color cardColor = isDark ? AppColors.deepnavypurple : AppColors.whiteOffTone;
    final Color borderColor = isDark ? AppColors.slateGray : AppColors.grayLight;
    final Color textColor = isDark ? AppColors.white : AppColors.black;
    final Color iconColor = isDark ? AppColors.white : AppColors.black;

    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: bgColor,
      surfaceTintColor: Colors.transparent,
      title: Row(
        children: [
          // Custom Back Button
          GestureDetector(
            onTap: onBack ?? () => Navigator.maybePop(context),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: borderColor, width: 1.5),
              ),
              child: Icon(
                Icons.arrow_back_rounded,
                color: iconColor,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.plusJakartaSans(
                color: textColor,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                height: 1.1,
              ),
            ),
          ),
        ],
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: borderColor.withOpacity(0.35),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);
}