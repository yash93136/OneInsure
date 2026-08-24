import 'package:flutter/material.dart';
import 'package:oneinsure/models/claim_data.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/review_section.dart';
import 'package:oneinsure/widgets/common_widgets.dart';
import 'claim_submitted_screen.dart';

class ReviewSubmitScreen extends StatelessWidget {
  final ClaimData data;
  const ReviewSubmitScreen({super.key, required this.data});

  List<Widget> _claimDetailRows() {
    switch (data.claimType) {
      case 'Health':
        return [
          ReviewRow(label: 'Type', value: data.claimType ?? ''),
          ReviewRow(label: 'Mode', value: data.claimMode ?? ''),
          ReviewRow(label: 'Hospital', value: data.hospitalName ?? ''),
          ReviewRow(label: 'Reason', value: data.hospReason ?? ''),
        ];
      case 'Motor':
        return [
          ReviewRow(label: 'Type', value: data.claimType ?? ''),
          ReviewRow(label: 'Incident', value: data.motorIncidentType ?? ''),
        ];
      case 'Life & Term':
        return [
          const ReviewRow(label: 'Type', value: 'Life'),
        ];
      default:
        return [
          ReviewRow(label: 'Type', value: data.claimType ?? ''),
          ReviewRow(label: 'Travel claim', value: data.travelClaimType ?? ''),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final missing = data.missingRequiredCount;
    return Scaffold(
      backgroundColor: context.bg,
      appBar:  AppBar(title: Text('Review & Submit')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          Text(
            "Here's what we're submitting — check this is right before you send it.",
            style: TextStyle(fontSize: 15.5, color: context.textSecondary, height: 1.4),
          ),
          const SizedBox(height: 20),
          ReviewSection(
            header: 'Policy',
            onEdit: () => Navigator.of(context).pop(),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.policyIcon ?? '', style: const TextStyle(fontSize: 22)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.policyName ?? '',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: context.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        data.policyProvider ?? '',
                        style: TextStyle(fontSize: 14, color: context.textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ReviewSection(
            header: 'Claim Details',
            onEdit: () => Navigator.of(context).pop(),
            child: Column(children: _claimDetailRows()),
          ),
          ReviewSection(
            header: 'Documents',
            onEdit: () => Navigator.of(context).pop(),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: context.accentDim,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.check, size: 18, color: context.accent),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${data.uploadedCount} of ${data.totalCount} uploaded',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: context.textPrimary,
                      ),
                    ),
                    Text(
                      missing == 0
                          ? 'All required documents ready'
                          : '$missing required docs missing',
                      style: TextStyle(fontSize: 13.5, color: context.textSecondary),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          PrimaryButton(
            label: 'Submit Claim',
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => ClaimSubmittedScreen(data: data)),
              );
            },
          ),
        ],
      ),
    );
  }
}
