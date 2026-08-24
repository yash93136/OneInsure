import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../quest/quest_anwer_screen.dart';

class VideoItem {
  final String category;
  final String title;
  final String duration;
  final bool bookmarked;
  const VideoItem({
    required this.category,
    required this.title,
    required this.duration,
    this.bookmarked = false,
  });
}

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  String _videoFilter = 'All';

  final List<VideoItem> _videos = const [
    VideoItem(
        category: 'HEALTH',
        title: 'What is a Deductible? (Plain English)',
        duration: '4:32',
        bookmarked: true),
    VideoItem(
        category: 'TERM LIFE',
        title: 'How Much Term Cover Do You Actually Need?',
        duration: '6:15'),
    VideoItem(
        category: 'CAR',
        title: 'Car Insurance Add-ons Worth Paying For',
        duration: '5:48'),
    VideoItem(
        category: 'HEALTH',
        title: 'Understanding Waiting Periods in Health Insurance',
        duration: '3:55',
        bookmarked: true),
    VideoItem(
        category: 'TWO-WHEELER',
        title: 'Bike Insurance: OD vs Third-Party',
        duration: '4:10'),
    VideoItem(
        category: 'GENERAL',
        title: 'The Insurance Basics You Were Never Taught',
        duration: '7:22'),
  ];

  List<VideoItem> get _filteredVideos => _videoFilter == 'All'
      ? _videos
      : _videos
          .where((v) => v.category.toLowerCase() == _videoFilter.toLowerCase())
          .toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Learn',
                    style: TextStyle(
                        color: context.textPrimary,
                        fontSize: 26,
                        fontWeight: FontWeight.w800)),
                OutlinedButton.icon(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: context.cardBorder),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  ),
                  icon: Icon(Icons.call_rounded, size: 15, color: context.textPrimary),
                  label: Text('Talk to advisor',
                      style: TextStyle(color: context.textPrimary, fontSize: 12.5)),
                ),
              ],
            ),
            const SizedBox(height: 18),

            SectionCard(children: [
              Text('YOUR PROGRESS',
                  style: TextStyle(
                      color: context.textSecondary,
                      fontSize: 11.5,
                      letterSpacing: 0.6,
                      fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Text('Insurance minus the jargon.',
                  style: TextStyle(
                      color: context.textPrimary,
                      fontSize: 19,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text('Learn one concept a day. No exams, no pressure — just clarity.',
                  style: TextStyle(color: context.textSecondary, fontSize: 13.5)),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(child: _statChip(context, '🔥', '7 day streak')),
                  const SizedBox(width: 10),
                  Expanded(child: _statChip(context, '⚡', '340 XP')),
                  const SizedBox(width: 10),
                  Expanded(child: _statChip(context, '⭐', '5/12 topics')),
                ],
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: 5 / 12,
                  minHeight: 6,
                  backgroundColor: context.cardBorder,
                  valueColor: AlwaysStoppedAnimation(context.accent),
                ),
              ),
              const SizedBox(height: 8),
              Text('5 of 12 topics done',
                  style: TextStyle(color: context.textSecondary, fontSize: 12.5)),
            ]),
            const SizedBox(height: 16),

            GestureDetector(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const QuestScreen()),
              ),
              child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF16321F),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFF2C5A38)),
              ),
              child: Row(
                children: [
                  const Text('🎯', style: TextStyle(fontSize: 26)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text('Protection Quest',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700)),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xFF34C989).withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text('+50 XP',
                                  style: TextStyle(
                                      color: Color(0xFF34C989),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          '5 quick questions · unlock your next cover badge',
                          style: TextStyle(color: Colors.white70, fontSize: 12.5),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: List.generate(5, (i) {
                            return Expanded(
                              child: Container(
                                margin: EdgeInsets.only(right: i == 4 ? 0 : 6),
                                height: 5,
                                decoration: BoxDecoration(
                                  color: i < 2
                                      ? const Color(0xFF34C989)
                                      : Colors.white24,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, color: Colors.white54),
                ],
              ),
            ),
            ),
            const SizedBox(height: 22),

            Text('TOOLS',
                style: TextStyle(
                    color: context.textSecondary,
                    fontSize: 11.5,
                    letterSpacing: 0.6,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _toolCard(context, '🧮', 'Calculator Arcade',
                      'Premium vs cover', '+30 XP', const Color(0xFF3AA0FF)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _toolCard(context, '❤️‍🩹', 'Health Cover Mission',
                      'Find your right cover', '+40 XP', const Color(0xFFE85D8A)),
                ),
              ],
            ),
            const SizedBox(height: 26),

            Text('Video Library',
                style: TextStyle(
                    color: context.textPrimary,
                    fontSize: 19,
                    fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            FilterChipsRow(
              options: const ['All', 'Health', 'Term', 'Car', 'Two-Wheeler'],
              selected: _videoFilter,
              onSelected: (v) => setState(() => _videoFilter = v),
            ),
            const SizedBox(height: 14),
            ..._filteredVideos.map((v) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: _videoCard(context, v),
                )),
          ],
        ),
      ),
    );
  }

  Widget _statChip(BuildContext context, String emoji, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: context.bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 4),
          Text(label,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: context.textPrimary,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _toolCard(BuildContext context, String emoji, String title, String subtitle,
      String xp, Color accent) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 10),
          Text(title,
              style: TextStyle(
                  color: context.textPrimary, fontSize: 14, fontWeight: FontWeight.w700)),
          const SizedBox(height: 3),
          Text(subtitle, style: TextStyle(color: context.textSecondary, fontSize: 12)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: accent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(xp,
                style: TextStyle(color: accent, fontSize: 11, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  Widget _videoCard(BuildContext context, VideoItem v) {
    return Container(
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.cardBorder),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: context.bg,
                  borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                ),
                child: Icon(Icons.play_circle_fill_rounded,
                    color: context.textSecondary, size: 30),
              ),
              Positioned(
                left: 6,
                bottom: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(v.duration,
                      style: const TextStyle(color: Colors.white, fontSize: 10.5)),
                ),
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(v.category,
                          style: TextStyle(
                              color: context.accent,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.4)),
                      Icon(
                        v.bookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                        size: 18,
                        color: v.bookmarked ? context.accent : context.textSecondary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(v.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: context.textPrimary,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          height: 1.3)),
                  const SizedBox(height: 4),
                  Text('tap to watch the explainer',
                      style: TextStyle(color: context.textSecondary, fontSize: 11.5)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
