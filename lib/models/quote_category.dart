class QuoteCategory {
  final String emoji;
  final String title;
  final String subtitle;
  final String priceRange;
  final bool popular;

  // Detail-sheet data
  final String costCaption;
  final String avgClaim;
  final String claimCaption;
  final double settlementRatio; // 0.0 - 1.0

  const QuoteCategory({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.priceRange,
    required this.costCaption,
    required this.avgClaim,
    required this.claimCaption,
    required this.settlementRatio,
    this.popular = false,
  });
}
