import 'package:flutter/material.dart';
import 'package:oneinsure/models/claim_data.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/buttons.dart';
import 'life_policy_details_screen.dart';

class CondolenceScreen extends StatelessWidget {
  final ClaimData data;
  const CondolenceScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
            return Scaffold(
              backgroundColor: context.bg,
              appBar:  AppBar(title: Text('Condolence')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
        children: [
          Center(
            child: Container(
              width: 96,
              height: 96,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: context.accentDim,
                shape: BoxShape.circle,
              ),
              child: const Text('🕊️', style: TextStyle(fontSize: 40)),
            ),
          ),
          const SizedBox(height: 28),
          Text(
            "We're sorry for your loss.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: context.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            "We'll take it from here — this doesn't need to be a form you fill out alone.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15.5, color: context.textSecondary, height: 1.5),
          ),
          const SizedBox(height: 32),
          PrimaryButton(
            label: 'Talk to a claims specialist now',
            leadingIcon: Icons.call,
            onPressed: () {},
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            label: "I'd rather start with the details",
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => LifePolicyDetailsScreen(data: data)),
              );
            },
          ),
          const SizedBox(height: 18),
          Text(
            'A specialist will call you within 4 hours of submitting your details.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13.5, color: context.textSecondary),
          ),
        ],
      ),
    );
  }
}
