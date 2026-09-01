import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/appcolor.dart';
import '../ai_chat_screen.dart';

class SahayScreen extends StatefulWidget {
  const SahayScreen({super.key});

  @override
  State<SahayScreen> createState() => _SahayScreenState();
}

class _SahayScreenState extends State<SahayScreen> {
  final TextEditingController _chatController = TextEditingController();

  final List<Map<String, String>> _suggestions = const [
    {'emoji': '📋', 'text': 'Explain what my health policy actually covers'},
    {'emoji': '🔍', 'text': "Find gaps in my family's protection"},
    {'emoji': '💰', 'text': "Tell me if I'm paying too much premium"},
    {'emoji': '⚡', 'text': 'Walk me through the claim process'},
  ];

  @override
  void dispose() {
    _chatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,

      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.only(bottom: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Text(
                  'Sahay AI',
                  style: GoogleFonts.plusJakartaSans(
                    color: context.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 24),

                    Container(
                      width: 92,
                      height: 92,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [AppColors.purple, AppColors.lightblue],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: const Icon(
                        Icons.auto_awesome_rounded,
                        color: AppColors.white,
                        size: 40,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      'Meet Sahay',
                      style: GoogleFonts.plusJakartaSans(
                        color: context.textPrimary,
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      'Your personal insurance explainer — trained on your actual policies. Not generic FAQs. Your covers, in plain language.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        color: context.textSecondary,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 24),

                    ..._suggestions.map(
                      (s) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _suggestionTile(
                          context,
                          s['emoji']!,
                          s['text']!,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Chat box is now part of the same scrollable screen
                    _chatBar(context),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openChat(String text) {
    if (text.trim().isEmpty) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatScreen(initialMessage: text.trim()),
      ),
    );
  }

  Widget _suggestionTile(BuildContext context, String emoji, String text) {
    return GestureDetector(
      onTap: () => _openChat(text),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
        decoration: BoxDecoration(
          color: context.isDark ? AppColors.darkNavy : AppColors.grayLight,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: context.cardBorder),
        ),
        child: Row(
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                text,
                style: GoogleFonts.inter(
                  color: context.isDark
                      ? AppColors.grayLight
                      : AppColors.grayLight,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chatBar(BuildContext context) {
    return Container(
      height: 120,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.isDark ? AppColors.darkNavy : AppColors.darkNavy,

        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.isDark
              ? AppColors.white.withValues(alpha: 0.07)
              : AppColors.darkNavy,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Chat with Sahay',
            style: GoogleFonts.plusJakartaSans(
              color: context.isDark ? AppColors.grayLight : AppColors.darkNavy,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: context.isDark
                        ? AppColors.darknavyblue
                        : AppColors.darkNavy,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: TextField(
                    controller: _chatController,
                    style: GoogleFonts.plusJakartaSans(
                      color: context.isDark
                          ? AppColors.white
                          : AppColors.darkNavy,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Type your question...',
                      hintStyle: GoogleFonts.plusJakartaSans(
                        color: context.isDark
                            ? AppColors.slateGray
                            : AppColors.darkNavy,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: context.isDark
                              ? AppColors.white.withValues(alpha: 0.12)
                              : AppColors.darkNavy,
                          width: 1,
                        ),
                      ),

                      // Click / Focus border
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: context.isDark
                              ? AppColors.orangeDark
                              : AppColors.darkNavy,
                          width: 1.5,
                        ),
                      ),

                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 16,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: context.isDark ? AppColors.orange : AppColors.darkNavy,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: IconButton(
                  onPressed: () {
                    _openChat(_chatController.text);
                    _chatController.clear();
                  },
                  icon: Icon(
                    Icons.send_rounded,
                    size: 18,
                    color: context.isDark ? AppColors.white : AppColors.black,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
