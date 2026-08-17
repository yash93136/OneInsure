import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oneinsure/theme/app_theme.dart';

// NOTE: uses the `google_fonts` package for Plus Jakarta Sans, same as
// home_screen.dart. Add `google_fonts: ^6.2.1` (or latest) to pubspec.yaml.
//
// Theming: every color below comes from the same `context.bg / context.card /
// context.cardBorder / context.accent / context.textPrimary / textSecondary /
// isDark` extension already used in HomeScreen — so this screen automatically
// renders correctly in BOTH dark and light mode, no separate branches needed.

class ChatMessage {
  final String text;
  final bool isUser;
  final String time;

  const ChatMessage({
    required this.text,
    required this.isUser,
    required this.time,
  });
}

class ChatScreen extends StatefulWidget {
  final String? initialMessage;
  const ChatScreen({super.key, this.initialMessage});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  late final List<ChatMessage> _messages;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final timeStr = '${now.hour}:${now.minute.toString().padLeft(2, '0')}';
    _messages = [
      const ChatMessage(
        text: "Hi! I'm here to help. What would you like to know about your insurance?",
        isUser: false,
        time: '2:30 PM',
      ),
      if (widget.initialMessage != null)
        ChatMessage(text: widget.initialMessage!, isUser: true, time: timeStr),
    ];
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    // TODO: wire this up to the actual Sahay AI backend / bloc / provider.
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: DefaultTextStyle.merge(
          style: TextStyle(
            fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
          ),
          child: Column(
            children: [
              _header(),
              Expanded(child: _messageList()),
              _inputBar(),
            
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _header() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: context.cardBorder)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Icon(Icons.arrow_back_ios_new_rounded, color: context.textPrimary, size: 20),
          ),
          const SizedBox(width: 12),
          Text(
            'Sahay AI',
            style: TextStyle(
              color: context.textPrimary,
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // MESSAGE LIST
  // ============================================================

  Widget _messageList() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
      itemCount: _messages.length,
      itemBuilder: (context, index) => _bubble(_messages[index]),
    );
  }

  Widget _bubble(ChatMessage message) {
    final isUser = message.isUser;
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: isUser
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Align(
            alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.78,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 13,
                ),
                decoration: BoxDecoration(
                  color: isUser ? context.accent : context.card,
                  border: isUser ? null : Border.all(color: context.cardBorder),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(isUser ? 20 : 4),
                    topRight: Radius.circular(isUser ? 4 : 20),
                    bottomLeft: const Radius.circular(20),
                    bottomRight: const Radius.circular(20),
                  ),
                ),
                child: Text(
                  message.text,
                  style: TextStyle(
                    color: isUser ? Colors.white : context.textPrimary,
                    fontSize: 15,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: EdgeInsets.only(
              left: isUser ? 0 : 4,
              right: isUser ? 4 : 0,
            ),
            child: Text(
              message.time,
              style: TextStyle(color: context.textSecondary, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // INPUT BAR
  // ============================================================

  Widget _inputBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: Container(
        padding: const EdgeInsets.only(left: 18, right: 6),
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: context.cardBorder),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                style: TextStyle(color: context.textPrimary, fontSize: 14),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Type your question...',
                  hintStyle: TextStyle(
                    color: context.textSecondary,
                    fontSize: 14,
                  ),
                ),
                onSubmitted: (_) => _send(),
              ),
            ),
            GestureDetector(
              onTap: _send,
              child: Container(
                width: 42,
                height: 42,
                margin: const EdgeInsets.symmetric(vertical: 6),
                decoration: BoxDecoration(
                  color: context.bg.withOpacity(.5),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.send_rounded,
                  color: context.textPrimary,
                  size: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // BOTTOM NAV
  // ============================================================
  // If this app already has a shared bottom-nav shell wrapping every tab
  // (Home / Vault / Sahay AI / Learn / Profile), drop this method and use
  // that instead — duplicating nav bars per screen usually isn't desired.

}