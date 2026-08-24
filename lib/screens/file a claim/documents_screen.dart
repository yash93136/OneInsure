import 'package:flutter/material.dart';
import 'package:oneinsure/models/claim_data.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/document_tile.dart';
import 'package:oneinsure/widgets/common_widgets.dart';
import 'review_submit_screen.dart';

class DocumentsScreen extends StatefulWidget {
  final ClaimData data;
  const DocumentsScreen({super.key, required this.data});

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    return Scaffold(
      backgroundColor: context.bg,
      appBar:  AppBar(title: Text("Here's what we'll need")),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
              children: [
                Text(
                  'Have these ready — you can upload now or come back later, '
                  "we'll save your progress.",
                  style: TextStyle(fontSize: 15.5, color: context.textSecondary, height: 1.4),
                ),
                const SizedBox(height: 18),
                for (final item in data.documents)
                  DocumentTile(
                    item: item,
                    onUpload: () => setState(() => item.isUploaded = true),
                  ),
                const SizedBox(height: 8),
                const InfoBanner(
                  emoji: '💾',
                  text:
                      'Your progress is auto-saved. If you need to leave, come back to the Claim Hub to resume exactly where you left off.',
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            decoration: BoxDecoration(
              color: context.bg,
              border: Border(top: BorderSide(color: context.cardBorder)),
            ),
            child: Column(
              children: [
                Text(
                  '${data.uploadedCount} of ${data.totalCount} uploaded',
                  style: TextStyle(color: context.textSecondary, fontSize: 15),
                ),
                const SizedBox(height: 14),
                PrimaryButton(
                  label: 'Continue to Review',
                  icon: Icons.arrow_forward_rounded,
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => ReviewSubmitScreen(data: data)),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
