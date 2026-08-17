import 'package:flutter/material.dart';
import 'package:oneinsure/theme/app_theme.dart';

/// "What is a Deductible?" jaisi Health lesson/video detail screen.
/// Dark theme me orange accent, Light theme me indigo accent — automatically
/// ThemeController.mode ke hisaab se switch ho jayega (MaterialApp me
/// themeMode: ThemeController.mode.value use karna, jaisa neeche demo me hai).
class VideoDetailScreen extends StatelessWidget {
  const VideoDetailScreen({
    super.key,
    this.category = 'HEALTH',
    this.duration = '4:32',
    this.title = 'What is a Deductible? (Plain English)',
    this.description =
        'Confused by the word "deductible"? You\'re not alone. In this '
        'video, we break down exactly what it means and why it actually '
        'matters for your hospital bills.',
    this.takeaways = const [
      'Understand the core concept in plain language',
      'Know how it affects your wallet in real scenarios',
      'Find out what to look for when buying',
    ],
    this.thumbnailUrl,
  });

  final String category;
  final String duration;
  final String title;
  final String description;
  final List<String> takeaways;
  final String? thumbnailUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: Column(
          children: [
            _TopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _VideoThumbnail(
                      duration: duration,
                      imageUrl: thumbnailUrl,
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$category · $duration',
                            style: TextStyle(
                              color: context.accent,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            title,
                            style: TextStyle(
                              color: context.textPrimary,
                              fontWeight: FontWeight.w800,
                              fontSize: 26,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            description,
                            style: TextStyle(
                              color: context.textSecondary,
                              fontSize: 15,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 22),
                          _KeyTakeawaysCard(takeaways: takeaways),
                          const SizedBox(height: 16),
                          _StillFuzzyCard(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _RoundIconButton(
            icon: Icons.arrow_back,
            onTap: () => Navigator.of(context).maybePop(),
          ),
          Text(
            'Health',
            style: TextStyle(
              color: context.textPrimary,
              fontWeight: FontWeight.w800,
              fontSize: 20,
            ),
          ),
          _RoundIconButton(
            icon: Icons.bookmark,
            iconColor: context.accent,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({
    required this.icon,
    required this.onTap,
    this.iconColor,
  });

  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: context.cardBorder),
        ),
        child: Icon(icon, color: iconColor ?? context.textPrimary, size: 20),
      ),
    );
  }
}

class _VideoThumbnail extends StatelessWidget {
  const _VideoThumbnail({required this.duration, this.imageUrl});

  final String duration;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 10,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (imageUrl != null)
            Image.network(imageUrl!, fit: BoxFit.cover)
          else
            Container(color: context.isDark ? Colors.brown.shade900 : Colors.brown.shade200),
          Container(color: Colors.black.withOpacity(context.isDark ? 0.15 : 0.05)),
          Center(
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.5),
                color: Colors.white.withOpacity(0.15),
              ),
              child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 32),
            ),
          ),
          Positioned(
            right: 14,
            bottom: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.7),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                duration,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KeyTakeawaysCard extends StatelessWidget {
  const _KeyTakeawaysCard({required this.takeaways});

  final List<String> takeaways;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Key Takeaways',
            style: TextStyle(
              color: context.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 14),
          for (int i = 0; i < takeaways.length; i++)
            Padding(
              padding: EdgeInsets.only(bottom: i == takeaways.length - 1 ? 0 : 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: context.accent,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${i + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      takeaways[i],
                      style: TextStyle(
                        color: context.textSecondary,
                        fontSize: 14.5,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _StillFuzzyCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Still fuzzy? That's on us, not you.",
            style: TextStyle(
              color: context.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Insurance is genuinely confusing. Sahay can explain it '
            'simpler, or a real human can walk you through it.',
            style: TextStyle(
              color: context.textSecondary,
              fontSize: 14,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.auto_awesome, size: 18, color: context.accent),
                  label: Text(
                    'Explain simpler',
                    style: TextStyle(color: context.accent, fontWeight: FontWeight.w600),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(color: context.cardBorder),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.call, size: 18, color: context.textPrimary),
                  label: Text(
                    'Ask a human',
                    style: TextStyle(
                      color: context.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor:
                        context.isDark ? Colors.white.withOpacity(0.08) : Colors.grey.shade200,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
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

/// ------- Demo runner (dark/light dono dekhne ke liye) -------
/// Isko chalane ke liye ek naya main.dart bana ke ye use karo,
/// ya seedha yaha se copy kar lo:
///
/// void main() => runApp(const DemoApp());
///
/// class DemoApp extends StatelessWidget {
///   const DemoApp({super.key});
///   @override
///   Widget build(BuildContext context) {
///     return ValueListenableBuilder<ThemeMode>(
///       valueListenable: ThemeController.mode,
///       builder: (context, mode, _) {
///         return MaterialApp(
///           debugShowCheckedModeBanner: false,
///           themeMode: mode,
///           darkTheme: AppTheme.darkTheme,
///           theme: AppTheme.lightTheme,
///           home: const HealthLessonScreen(),
///         );
///       },
///     );
///   }
/// }