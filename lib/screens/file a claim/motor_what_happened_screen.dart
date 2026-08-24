import 'package:flutter/material.dart';
import 'package:oneinsure/models/claim_data.dart';
import 'package:oneinsure/models/document_item.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/common_widgets.dart';
import 'documents_screen.dart';

class MotorWhatHappenedScreen extends StatefulWidget {
  final ClaimData data;
  const MotorWhatHappenedScreen({super.key, required this.data});

  @override
  State<MotorWhatHappenedScreen> createState() => _MotorWhatHappenedScreenState();
}

class _MotorWhatHappenedScreenState extends State<MotorWhatHappenedScreen> {
  String _incident = 'Accident / Own Damage';
  bool _fir = false;

  static const incidents = [
    ('💥', 'Accident / Own Damage'),
    ('👤', 'Third-Party Damage'),
    ('🚨', 'Theft'),
  ];

  Widget _incidentTile(String icon, String label) {
    final selected = _incident == label;
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => setState(() => _incident = label),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        decoration: BoxDecoration(
          color: selected ? context.accentDim : context.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? context.accent : context.cardBorder,
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: selected ? context.accent : context.textPrimary,
                ),
              ),
            ),
            if (selected)
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(shape: BoxShape.circle, color: context.accent),
                child: Icon(Icons.check, size: 16, color: context.isDark ? Colors.black87 : Colors.white),
              )
            else
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: context.cardBorder, width: 2),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _continue() {
    widget.data.motorIncidentType = _incident;
    widget.data.firFiled = _fir;
    widget.data.documents = [
      DocumentItem(title: 'RC copy', isRequired: true, isUploaded: true),
      DocumentItem(title: 'Driving licence', isRequired: true, isUploaded: true),
      DocumentItem(title: 'Policy copy', isRequired: true, isUploaded: true),
      DocumentItem(title: 'FIR copy (if filed)', isRequired: false, isUploaded: true),
      DocumentItem(title: 'Repair estimate', isRequired: false, isUploaded: false),
    ];
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => DocumentsScreen(data: widget.data)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar:  AppBar(title: Text('What happened?')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          for (final i in incidents) _incidentTile(i.$1, i.$2),
          const SizedBox(height: 8),
          Text(
            'Is an FIR filed?',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: context.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _yesNo(context, 'Yes', true),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _yesNo(context, 'No', false),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const InfoBanner(
            emoji: '⚠️',
            text:
                'For theft and third-party claims, an FIR is usually required. You can continue and add it later, but settlement may be delayed.',
          ),
          const SizedBox(height: 28),
          PrimaryButton(label: 'Continue', icon: Icons.arrow_forward_rounded, onPressed: _continue),
        ],
      ),
    );
  }

  Widget _yesNo(BuildContext context, String label, bool isYes) {
    final selected = _fir == isYes;
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => setState(() => _fir = isYes),
      child: Container(
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? context.accentDim : context.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? context.accent : context.cardBorder,
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: selected ? context.accent : context.textPrimary,
          ),
        ),
      ),
    );
  }
}
