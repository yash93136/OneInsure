import 'package:flutter/material.dart';
import 'package:oneinsure/models/claim_data.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/option_tiles.dart';
import 'claim_type_screen.dart';

class _PolicyOption {
  final String icon;
  final String name;
  final String provider;
  final String category;
  const _PolicyOption(this.icon, this.name, this.provider, this.category);
}

class SelectPolicyScreen extends StatefulWidget {
  const SelectPolicyScreen({super.key});

  @override
  State<SelectPolicyScreen> createState() => _SelectPolicyScreenState();
}

class _SelectPolicyScreenState extends State<SelectPolicyScreen> {
  static const _policies = [
    _PolicyOption('🏥', 'Star Health Family Floater', 'Star Health Insurance', 'Health'),
    _PolicyOption('🛡️', 'HDFC Life Click 2 Protect', 'HDFC Life Insurance', 'Term Life'),
    _PolicyOption('🚗', 'Bajaj Allianz Car Insurance', 'Bajaj Allianz General', 'Car'),
    _PolicyOption('🏍️', 'ICICI Lombard Two Wheeler', 'ICICI Lombard General', 'Two-Wheeler'),
  ];

  int? _selected;

  void _goNext(_PolicyOption p) {
    final data = ClaimData()
      ..policyIcon = p.icon
      ..policyName = p.name
      ..policyProvider = p.provider
      ..policyCategory = p.category;
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ClaimTypeScreen(data: data)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar:  AppBar(title: Text('Which policy is this for?')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          Text(
            'We found these policies linked to your account.',
            style: TextStyle(fontSize: 15.5, color: context.textSecondary),
          ),
          const SizedBox(height: 18),
          for (int i = 0; i < _policies.length; i++)
            RadioOptionTile(
              icon: _policies[i].icon,
              title: _policies[i].name,
              subtitle: '${_policies[i].provider} · ${_policies[i].category}',
              selected: _selected == i,
              onTap: () {
                setState(() => _selected = i);
                _goNext(_policies[i]);
              },
            ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: context.cardBorder, style: BorderStyle.solid),
            ),
            child: Center(
              child: Text(
                "This policy isn't in the list",
                style: TextStyle(color: context.textSecondary, fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
