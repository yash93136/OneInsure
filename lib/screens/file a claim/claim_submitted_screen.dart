import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oneinsure/models/claim_data.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/buttons.dart';
import 'claims_hub_screen.dart';

class ClaimSubmittedScreen extends StatelessWidget {
  final ClaimData data;
  const ClaimSubmittedScreen({super.key, required this.data});

  String get _claimId {
    final n = 1000 + Random().nextInt(9000);
    return 'CLM-2026-$n';
  }

  Widget _nextStepRow(
    BuildContext context,
    String icon,
    String text,
    String time,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15.5,
                color: context.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            time,
            style: TextStyle(fontSize: 13.5, color: context.textSecondary),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final claimId = _claimId;
    return Scaffold(
        backgroundColor: context.bg,
        appBar:  AppBar(title: Text('Claim Submitted')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 28, 16, 24),
        children: [
          Center(
            child: Container(
              width: 88,
              height: 88,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppTheme.successBg,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, color: AppTheme.success, size: 44),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Claim $claimId is with us.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w800,
              color: context.textPrimary,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Priya Sharma is your specialist — reach out anytime.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15.5, color: context.textSecondary),
          ),
          const SizedBox(height: 24),
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {
              Clipboard.setData(ClipboardData(text: claimId));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Claim reference copied')),
              );
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24),
              decoration: BoxDecoration(
                color: context.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: context.cardBorder),
              ),
              child: Column(
                children: [
                  Text(
                    claimId,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: context.accent,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Tap to copy your claim reference',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: context.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: context.card,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: context.cardBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'What happens next',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: context.textPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                _nextStepRow(
                  context,
                  '📨',
                  'Acknowledgement sent to your phone',
                  'Now',
                ),
                _nextStepRow(
                  context,
                  '👤',
                  'Specialist reviews your documents',
                  '2–4 hrs',
                ),
                _nextStepRow(
                  context,
                  '🏦',
                  'Insurer notified and claim registered',
                  '1 business day',
                ),
                _nextStepRow(
                  context,
                  '💬',
                  'Status updates on every change',
                  'Ongoing',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: context.card,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: context.cardBorder),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: context.chipBg,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    '🧑\u200d💼',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Priya Sharma',
                        style: TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
                          color: context.textPrimary,
                        ),
                      ),
                      Text(
                        'Your claims specialist',
                        style: TextStyle(
                          fontSize: 13.5,
                          color: context.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    backgroundColor: context.chipBg,
                    side: BorderSide(color: context.cardBorder),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: Icon(Icons.call, size: 16, color: context.textPrimary),
                  label: Text(
                    'Call',
                    style: TextStyle(color: context.textPrimary),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: 'Back to Claims Hub',
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const ClaimsHubScreen()),
                (route) => false,
              );
            },
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            label: 'Go to Home',
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const ClaimsHubScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}
