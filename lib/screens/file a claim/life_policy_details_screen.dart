import 'package:flutter/material.dart';
import 'package:oneinsure/models/claim_data.dart';
import 'package:oneinsure/models/document_item.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/app_text_field.dart';
import 'package:oneinsure/widgets/common_widgets.dart' hide AppTextField;
import 'documents_screen.dart';

class LifePolicyDetailsScreen extends StatefulWidget {
  final ClaimData data;
  const LifePolicyDetailsScreen({super.key, required this.data});

  @override
  State<LifePolicyDetailsScreen> createState() => _LifePolicyDetailsScreenState();
}

class _LifePolicyDetailsScreenState extends State<LifePolicyDetailsScreen> {
  String? _relationship;
  late final TextEditingController _nameCtrl;
  late final TextEditingController _dateCtrl;

  static const relations = ['Nominee', 'Legal Heir', 'Other'];

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _dateCtrl = TextEditingController();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        widget.data.dateOfPassing = picked;
        _dateCtrl.text = '${picked.day}/${picked.month}/${picked.year}';
      });
    }
  }

  Widget _relationTile(String label) {
    final selected = _relationship == label;
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => setState(() => _relationship = label),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? context.accent : context.cardBorder,
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? context.accent : Colors.transparent,
                border: Border.all(
                  color: selected ? context.accent : context.cardBorder,
                  width: 2,
                ),
              ),
              child: selected ? Icon(Icons.check, size: 14, color: context.onAccent) : null,
            ),
            const SizedBox(width: 14),
            Text(
              label,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: context.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _continue() {
    widget.data.relationship = _relationship;
    widget.data.policyholderName = _nameCtrl.text;
    widget.data.documents = [
      DocumentItem(title: 'Original death certificate', isRequired: true, isUploaded: true),
      DocumentItem(title: 'Policy copy', isRequired: true, isUploaded: true),
      DocumentItem(title: 'ID proof (Aadhaar / PAN)', isRequired: true, isUploaded: true),
      DocumentItem(title: "Nominee's ID proof", isRequired: true, isUploaded: true),
      DocumentItem(title: 'Cancelled cheque / bank proof', isRequired: true, isUploaded: true),
    ];
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => DocumentsScreen(data: widget.data)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar:  AppBar(title: Text('A few details about the policy')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          Text(
            'Your relationship to the policyholder',
            style: TextStyle(fontSize: 15.5, color: context.textSecondary),
          ),
          const SizedBox(height: 14),
          for (final r in relations) _relationTile(r),
          const SizedBox(height: 8),
          const FieldLabel("Policyholder's Full Name"),
          AppTextField(controller: _nameCtrl, hint: 'Enter full name'),
          const SizedBox(height: 22),
          const FieldLabel('Date of Passing'),
          AppTextField(
            controller: _dateCtrl,
            hint: 'Select date',
            readOnly: true,
            onTap: _pickDate,
            suffixIcon: Icon(Icons.calendar_today_outlined, color: context.textSecondary, size: 20),
          ),
          const SizedBox(height: 18),
          InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () {},
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                color: context.card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: context.cardBorder),
              ),
              child: Center(
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 15.5, color: context.textPrimary),
                    children: [
                      const WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: Padding(
                          padding: EdgeInsets.only(right: 8),
                          child: Text('📞', style: TextStyle(fontSize: 15)),
                        ),
                      ),
                      const TextSpan(text: 'Not sure about any field? '),
                      TextSpan(
                        text: 'Call us',
                        style: TextStyle(color: context.accent, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 28),
          PrimaryButton(label: 'Continue', icon: Icons.arrow_forward_rounded, onPressed: _continue),
        ],
      ),
    );
  }
}
