import 'package:flutter/material.dart';
import 'package:oneinsure/models/claim_data.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/option_tiles.dart';
import 'hospitalisation_details_screen.dart';

class ClaimModeScreen extends StatefulWidget {
  final ClaimData data;
  const ClaimModeScreen({super.key, required this.data});
  @override
  State<ClaimModeScreen> createState() => _ClaimModeScreenState();
}

class _ClaimModeScreenState extends State<ClaimModeScreen> {
  late ClaimData data;

  @override
  void initState() {
    data = widget.data;
    super.initState();
  }

  void _select(BuildContext context, String mode) {
    data.claimMode = mode;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => HospitalisationDetailsScreen(data: data),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar:  AppBar(title: Text('How would you like to claim?')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          IconDescriptionCard(
            icon: '🏦',
            title: 'Cashless',
            description:
                "Hospital bills the insurer directly. You pay only what isn't covered.",
            onTap: () => _select(context, 'Cashless'),
          ),
          IconDescriptionCard(
            icon: '💸',
            title: 'Reimbursement',
            description:
                'You pay the hospital first, we help you claim it back.',
            onTap: () => _select(context, 'Reimbursement'),
          ),
        ],
      ),
    );
  }
}
