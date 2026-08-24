import 'package:flutter/material.dart';
import 'package:oneinsure/models/claim_data.dart';
import 'package:oneinsure/models/document_item.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/app_text_field.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/chip_selector.dart';
import 'package:oneinsure/widgets/common_widgets.dart' hide AppTextField;
import 'documents_screen.dart';

class HospitalisationDetailsScreen extends StatefulWidget {
  final ClaimData data;
  const HospitalisationDetailsScreen({super.key, required this.data});

  @override
  State<HospitalisationDetailsScreen> createState() =>
      _HospitalisationDetailsScreenState();
}

class _HospitalisationDetailsScreenState
    extends State<HospitalisationDetailsScreen> {
  late final TextEditingController _hospitalCtrl;
  late final TextEditingController _dateCtrl;
  String? _reason;

  static const reasons = [
    'Accident',
    'Planned Surgery',
    'Sudden Illness',
    'Maternity',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    _hospitalCtrl = TextEditingController(text: widget.data.hospitalName ?? '');
    _dateCtrl = TextEditingController();
    _reason = widget.data.hospReason ?? 'Accident';
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        widget.data.admissionDate = picked;
        _dateCtrl.text = '${picked.day}/${picked.month}/${picked.year}';
      });
    }
  }

  void _continue() {
    widget.data.hospitalName = _hospitalCtrl.text;
    widget.data.hospReason = _reason;
    widget.data.documents = [
      DocumentItem(title: 'Policy copy', isRequired: true, isUploaded: true),
      DocumentItem(title: 'ID proof (Aadhaar / PAN)', isRequired: true, isUploaded: true),
      DocumentItem(title: 'Pre-authorisation form', isRequired: true, isUploaded: true),
      DocumentItem(title: 'Itemised hospital bills', isRequired: true, isUploaded: false),
      DocumentItem(title: 'Prescriptions & reports', isRequired: false, isUploaded: false),
    ];
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => DocumentsScreen(data: widget.data)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar:  AppBar(title: Text('Tell us about the hospitalisation')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          const FieldLabel('Hospital Name'),
          AppTextField(controller: _hospitalCtrl, hint: 'Enter hospital name'),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 20),
            child: Text(
              "Only hospitals in your insurer's network are eligible for cashless treatment.",
              style: TextStyle(fontSize: 13.5, color: context.textSecondary, height: 1.4),
            ),
          ),
          const FieldLabel('Admission Date'),
          AppTextField(
            controller: _dateCtrl,
            hint: 'Select date',
            readOnly: true,
            onTap: _pickDate,
            suffixIcon: Icon(Icons.calendar_today_outlined, color: context.textSecondary, size: 20),
          ),
          const SizedBox(height: 22),
          const FieldLabel('Reason for Hospitalisation'),
          ChipSelector(
            options: reasons,
            selected: _reason,
            onSelected: (v) => setState(() => _reason = v),
          ),
          const SizedBox(height: 32),
          PrimaryButton(label: 'Continue', icon: Icons.arrow_forward_rounded, onPressed: _continue),
        ],
      ),
    );
  }
}
