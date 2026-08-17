import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'main_screens/home_tab_screen.dart';
import 'main_screens/vault_screen.dart';
import 'main_screens/sahay_screen.dart';
import 'main_screens/learn_screen.dart';
import 'main_screens/profile_full_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        onVaultTap: () => setState(() => _currentIndex = 1),
        onSahayTap: () => setState(() => _currentIndex = 2),
        onLearnTap: () => setState(() => _currentIndex = 3),
      ),
      const VaultScreen(),
      const SahayScreen(),
      const LearnScreen(),
      const ProfileFullScreen(),
    ];
    return Scaffold(
      backgroundColor: context.bg,
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: context.cardBorder)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          backgroundColor: context.bg,
          selectedItemColor: context.accent,
          unselectedItemColor: context.textSecondary,
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 11,
          unselectedFontSize: 11,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.lock_rounded), label: 'Vault'),
            BottomNavigationBarItem(icon: Icon(Icons.auto_awesome_rounded), label: 'Sahay AI'),
            BottomNavigationBarItem(icon: Icon(Icons.menu_book_rounded), label: 'Learn'),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
