import 'package:flutter/material.dart';
import 'package:oneinsure/models/document_item.dart';
import 'package:oneinsure/theme/app_theme.dart';

/// Row for "Here's what we'll need": checkbox-like icon, title, subtitle
/// (Required/Optional · Uploaded/Tap to upload) and a trailing Upload pill.
class DocumentTile extends StatelessWidget {
  final DocumentItem item;
  final VoidCallback onUpload;

  const DocumentTile({super.key, required this.item, required this.onUpload});

  @override
  Widget build(BuildContext context) {
    final uploaded = item.isUploaded;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: uploaded ? context.accent : context.cardBorder,
          width: uploaded ? 1.6 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: uploaded ? context.accentDim : context.chipBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              uploaded ? Icons.check : Icons.upload,
              size: 18,
              color: uploaded ? context.accent : context.textSecondary,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                    color: uploaded ? context.accent : context.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  uploaded
                      ? '${item.isRequired ? 'Required' : 'Optional'} · Uploaded ✓'
                      : '${item.isRequired ? 'Required' : 'Optional'} · Tap to upload',
                  style: TextStyle(fontSize: 13, color: context.textSecondary),
                ),
              ],
            ),
          ),
          if (!uploaded)
            TextButton(
              onPressed: onUpload,
              style: TextButton.styleFrom(
                backgroundColor: context.accentDim,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              ),
              child: Text(
                'Upload',
                style: TextStyle(color: context.accent, fontWeight: FontWeight.w700),
              ),
            ),
        ],
      ),
    );
  }
}
