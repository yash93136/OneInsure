import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _items = [
    _NavItemData(icon: Icons.home_rounded, label: 'Home'),
    _NavItemData(icon: Icons.lock_rounded, label: 'Vault'),
    _NavItemData(icon: Icons.auto_awesome_rounded, label: 'Sahay AI', isCenter: true),
    _NavItemData(icon: Icons.menu_book_rounded, label: 'Learn'),
    _NavItemData(icon: Icons.person_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 10, bottom: 6),
      decoration: BoxDecoration(
        color: context.bg,
        border: Border(top: BorderSide(color: context.cardBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(_items.length, (i) {
            final item = _items[i];
            final active = i == currentIndex;
            return GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (item.isCenter)
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [Color(0xFF7C7CF0), Color(0xFF5B6EF5)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        border: active
                            ? Border.all(color: context.accent, width: 2)
                            : null,
                      ),
                      child: Icon(item.icon, color: Colors.white, size: 20),
                    )
                  else
                    Icon(
                      item.icon,
                      size: 24,
                      color: active ? context.accent : context.textSecondary,
                    ),
                  const SizedBox(height: 4),
                  Text(
                    item.label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                      color: active ? context.accent : context.textSecondary,
                    ),
                  ),
                  if (active) ...[
                    const SizedBox(height: 3),
                    Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: context.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavItemData {
  final IconData icon;
  final String label;
  final bool isCenter;
  const _NavItemData({required this.icon, required this.label, this.isCenter = false});
}
