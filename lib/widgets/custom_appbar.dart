import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oneinsure/screens/talk_to_advisor_screen.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/appcolor.dart';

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

  /// Simple text title variant
  factory CustomAppBar.simple({
    Key? key,
    required String text,
    double toolbarHeight = 72,
    double titleSpacing = 30,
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
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.plusJakartaSans(
          color: context.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w800,
          height: 1.2,
        ),
      ),
    );
  }

  /// Logo + brand name variant
  
  factory CustomAppBar.brand({
    Key? key,
    double toolbarHeight = 67,
    double titleSpacing = 30,
    required BuildContext context,
  }) {
    final isDark = context.isDark;

    return CustomAppBar(
      key: key,
      toolbarHeight: toolbarHeight,
      titleSpacing: titleSpacing,
      showBottomDivider: true,
      title: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF4FA8FF),
                  Color(0xFF7B5CFA),
                ],
              ),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(
              Icons.vpn_key_outlined,
              color: Colors.white,
              size: 18,
            ),
          ),

          const SizedBox(width: 8),

          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'One',
                  style: GoogleFonts.plusJakartaSans(
                     color: isDark
                ?AppColors.white
                : AppColors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextSpan(
                  text: 'Insure',
                  style: GoogleFonts.plusJakartaSans(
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
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,

     

      automaticallyImplyLeading: false,

      toolbarHeight: toolbarHeight,

      titleSpacing: titleSpacing,

      title: title,

      actions: showAdvisorButton
          ? [
              Padding(
                padding: const EdgeInsets.only(right: 25),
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
  Size get preferredSize {
    return Size.fromHeight(
      toolbarHeight + (showBottomDivider ? 1 : 0),
    );
  }
}

class _AdvisorButton extends StatelessWidget {
  const _AdvisorButton();

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const AdvisorListScreen(),
            ),
          );
        },
        child: Container(
         
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 7,
          ),
          decoration: BoxDecoration(
             color: isDark
                ?AppColors.darknavyblue
                : AppColors.whiteOffTone,
            // color: const Color(0xFF131C33),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
               color: isDark
                ?AppColors.grayLight.withValues(alpha: 0.33)
                : AppColors.grayLight.withValues(alpha: 0.33),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
               Icon(
                Icons.phone_outlined,
                 color: isDark
                ?AppColors.white
                : AppColors.black,
                size: 15,
              ),

              const SizedBox(width: 6),

              Flexible(
                child: Text(
                  'Talk to advisor',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                   color: isDark
                ?AppColors.white
                : AppColors.black,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    height: 18 / 12,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}