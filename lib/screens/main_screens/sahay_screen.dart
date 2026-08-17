import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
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
      backgroundColor: context.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Text('Sahay AI',
                  style: TextStyle(
                      color: context.textPrimary,
                      fontSize: 26,
                      fontWeight: FontWeight.w800)),
            ),
            Expanded(
              child: SingleChildScrollView(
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
                          colors: [Color(0xFF7C7CF0), Color(0xFF5B6EF5)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: const Icon(Icons.auto_awesome_rounded,
                          color: Colors.white, size: 40),
                    ),
                    const SizedBox(height: 20),
                    Text('Meet Sahay',
                        style: TextStyle(
                            color: context.textPrimary,
                            fontSize: 26,
                            fontWeight: FontWeight.w800)),
                    const SizedBox(height: 12),
                    Text(
                      'Your personal insurance explainer — trained on your actual policies. Not generic FAQs. Your covers, in plain language.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: context.textSecondary, fontSize: 14.5, height: 1.5),
                    ),
                    const SizedBox(height: 24),
                    ..._suggestions.map((s) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _suggestionTile(context, s['emoji']!, s['text']!),
                        )),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            _chatBar(context),
          ],
        ),
      ),
    );
  }

  void _openChat(String text) {
    if (text.trim().isEmpty) return;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ChatScreen(initialMessage: text.trim())),
    );
  }

  Widget _suggestionTile(BuildContext context, String emoji, String text) {
    return GestureDetector(
      onTap: () => _openChat(text),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: context.cardBorder),
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 14),
            Expanded(
              child: Text(text,
                  style: TextStyle(color: context.textPrimary, fontSize: 14.5)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chatBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: context.cardBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Chat with Sahay',
                style: TextStyle(
                    color: context.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: context.bg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: TextField(
                      controller: _chatController,
                      style: TextStyle(color: context.textPrimary),
                      decoration: InputDecoration(
                        hintText: 'Type your question...',
                        hintStyle: TextStyle(color: context.textSecondary),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: context.accent,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: IconButton(
                    onPressed: () {
                      _openChat(_chatController.text);
                      _chatController.clear();
                    },
                    icon: Icon(Icons.send_rounded,
                        color: context.isDark ? Colors.black87 : Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
