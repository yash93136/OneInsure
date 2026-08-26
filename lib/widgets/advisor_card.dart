import 'package:flutter/material.dart';
import 'package:oneinsure/models/advisor.dart';
import 'package:oneinsure/screens/call_screen.dart' show CallScreen;
import 'package:oneinsure/screens/chat_screen.dart' show ChatScreen;
import 'package:oneinsure/theme/app_theme.dart';

class AdvisorCard extends StatelessWidget {
  final Advisor advisor;

  const AdvisorCard({
    super.key,
    required this.advisor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.cardBorder,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _avatar(context),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      advisor.name,
                      style: TextStyle(
                        color: context.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      advisor.role.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: context.textSecondary,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),

                    const SizedBox(height: 7),

                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFFFA800),
                          size: 18,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${advisor.rating}',
                          style: TextStyle(
                            color: context.textPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          ' (${advisor.reviews})',
                          style: TextStyle(
                            color: context.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          '  ·  ${advisor.years} yrs',
                          style: TextStyle(
                            color: context.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: advisor.languages
                .map(
                  (lang) => _LanguagePill(label: lang),
                )
                .toList(),
          ),

          const SizedBox(height: 14),

          advisor.bookOnly
              ? _bookSlotButton(context)
              : _actionsRow(context),
        ],
      ),
    );
  }

  Widget _avatar(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: advisor.avatarColor,
            borderRadius: BorderRadius.circular(17),
          ),
          child: Center(
            child: Text(
              advisor.initials,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
          ),
        ),

        Positioned(
          right: -1,
          bottom: -1,
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: advisor.online
                  ? const Color(0xFF19C96B)
                  : context.textSecondary.withOpacity(0.4),
              border: Border.all(
                color: context.card,
                width: 2,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _actionsRow(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: SizedBox(
            height: 46,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatScreen(advisor: advisor),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: context.accent,
                foregroundColor: context.onAccent,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(
                Icons.chat_bubble_outline_rounded,
                size: 18,
              ),
              label: const Text(
                'Chat',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _squareIconButton(
            context,
            icon: Icons.call_outlined,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CallScreen(
                  advisor: advisor,
                  isVideo: false,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _squareIconButton(
            context,
            icon: Icons.videocam_outlined,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CallScreen(
                  advisor: advisor,
                  isVideo: true,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _squareIconButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      height: 46,
      child: Material(
        color: context.chipBg,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Icon(
            icon,
            color: context.textPrimary,
            size: 21,
          ),
        ),
      ),
    );
  }

  Widget _bookSlotButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: Material(
        color: context.chipBg,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () {},
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.keyboard_arrow_down_rounded,
                color: context.textPrimary,
                size: 22,
              ),
              const SizedBox(width: 5),
              Text(
                'Book a Slot',
                style: TextStyle(
                  color: context.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguagePill extends StatelessWidget {
  final String label;

  const _LanguagePill({
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: context.chipBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.cardBorder,
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: context.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}