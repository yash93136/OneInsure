import 'package:flutter/material.dart';
import 'package:oneinsure/models/advisor.dart';
import 'package:oneinsure/models/chat_message.dart';
import 'package:oneinsure/widgets/chat_bubble.dart';
import '../theme/app_theme.dart';

import 'call_screen.dart';

class ChatScreen extends StatefulWidget {
  final Advisor advisor;
  const ChatScreen({super.key, required this.advisor});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<ChatMessage> _messages = [
    const ChatMessage(
      text: "Hi! I'm here to help. What would you like to know about "
          'your insurance?',
      isMe: false,
      time: '2:30 PM',
    ),
  ];

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    final time = TimeOfDay.now().format(context);
    setState(() {
      _messages.add(ChatMessage(text: text, isMe: true, time: time));
      _messages.add(
        ChatMessage(
          text: "I've helped many clients with this exact situation. "
              "Here's what works best.",
          isMe: false,
          time: time,
        ),
      );
    });
    _controller.clear();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final advisor = widget.advisor;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _header(context, advisor),
            Divider(height: 1, color: context.cardBorder),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: _messages.length,
                itemBuilder: (_, i) => ChatBubble(message: _messages[i]),
              ),
            ),
            _inputBar(context),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context, Advisor advisor) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Row(
        children: [
          _squareButton(
            context,
            icon: Icons.arrow_back_rounded,
            onTap: () => Navigator.maybePop(context),
          ),
          const SizedBox(width: 10),
          CircleAvatar(
            radius: 20,
            backgroundColor: advisor.avatarColor,
            child: Text(
              advisor.initials,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  advisor.name,
                  style: TextStyle(
                    color: context.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                Text(
                  advisor.online ? 'Online · replies instantly' : 'Offline',
                  style: TextStyle(
                    color: advisor.online
                        ? const Color(0xFF34C989)
                        : context.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          _squareButton(
            context,
            icon: Icons.call_outlined,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CallScreen(advisor: advisor, isVideo: false),
              ),
            ),
          ),
          const SizedBox(width: 10),
          _squareButton(
            context,
            icon: Icons.videocam_outlined,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CallScreen(advisor: advisor, isVideo: true),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _squareButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: 40,
      height: 40,
      child: Material(
        color: context.card,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Icon(icon, color: context.textPrimary, size: 18),
        ),
      ),
    );
  }

  Widget _inputBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              height: 50,
              decoration: BoxDecoration(
                color: context.card,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Center(
                child: TextField(
                  controller: _controller,
                  onSubmitted: (_) => _send(),
                  style: TextStyle(color: context.textPrimary),
                  decoration: InputDecoration(
                    hintText: 'Type your question...',
                    hintStyle: TextStyle(color: context.textSecondary),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 50,
            height: 50,
            child: Material(
              color: context.card,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: _send,
                child: Icon(Icons.send_rounded, color: context.accent),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
