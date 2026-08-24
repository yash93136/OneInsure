import 'package:flutter/material.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/buttons.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/claim_card.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/status_badge.dart';
import 'select_policy_screen.dart';

class ClaimsHubScreen extends StatefulWidget {
  const ClaimsHubScreen({super.key});

  @override
  State<ClaimsHubScreen> createState() => _ClaimsHubScreenState();
}

class _ClaimsHubScreenState extends State<ClaimsHubScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar:  AppBar(title: Text('Claims')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          Text(   
            'Your Claims',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: context.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          const ClaimCard(
            icon: '🏥',
            title: 'Star Health Family Floater',
            claimId: 'CLM-2026-4821',
            date: '12 Jul 2026',
            status: ClaimStatus.underReview,
            filledSteps: 1,
          ),
          const SizedBox(height: 16),
          const ClaimCard(
            icon: '🚗',
            title: 'Bajaj Allianz Car Insurance',
            claimId: 'CLM-2026-2104',
            date: '3 Mar 2026',
            status: ClaimStatus.settled,
            filledSteps: 3,
            settledNote: 'Settled for ₹38,500',
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: 'Raise a New Claim',
            showArrow: true,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SelectPolicyScreen()),
              );
            },
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            label: 'Need help? Talk to us',
            leadingIcon: Icons.call,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
