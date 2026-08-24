class DocumentItem {
  final String title;
  final bool isRequired;
  bool isUploaded;
  final bool verified;
  String get name => title;

  DocumentItem({
    required this.title,
    required this.isRequired,
    this.isUploaded = false,
    this.verified = false,
  });
}
