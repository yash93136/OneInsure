import 'package:flutter/material.dart';
import 'package:oneinsure/models/claim_data.dart';
import 'package:oneinsure/models/document_item.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/app_text_field.dart';
import 'package:oneinsure/widgets/common_widgets.dart' hide AppTextField;
import 'documents_screen.dart';

class TravelDetailsScreen extends StatefulWidget {
  final ClaimData data;
  const TravelDetailsScreen({super.key, required this.data});

  @override
  State<TravelDetailsScreen> createState() => _TravelDetailsScreenState();
}

class _TravelDetailsScreenState extends State<TravelDetailsScreen> {
  late final TextEditingController _datesCtrl;
  late final TextEditingController _descCtrl;

  @override
  void initState() {
    super.initState();
    _datesCtrl = TextEditingController();
    _descCtrl = TextEditingController();
  }

  Future<void> _pickDates() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        _datesCtrl.text =
            '${picked.start.day}/${picked.start.month}/${picked.start.year} - ${picked.end.day}/${picked.end.month}/${picked.end.year}';
      });
    }
  }

  void _continue() {
    widget.data.tripDates = _datesCtrl.text;
    widget.data.travelDescription = _descCtrl.text;
    widget.data.documents = [
      DocumentItem(title: 'Policy copy', isRequired: true, isUploaded: true),
      DocumentItem(title: 'ID proof (Aadhaar / PAN)', isRequired: true, isUploaded: true),
      DocumentItem(title: 'Boarding pass', isRequired: true, isUploaded: true),
      DocumentItem(title: 'Airline / hospital documents', isRequired: true, isUploaded: true),
      DocumentItem(title: 'Expense receipts', isRequired: false, isUploaded: true),
    ];
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => DocumentsScreen(data: widget.data)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar:  AppBar(title: Text('Tell us what happened')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: context.accentDim,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              widget.data.travelClaimType ?? '',
              style: TextStyle(
                color: context.accent,
                fontWeight: FontWeight.w700,
                fontSize: 15.5,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const InfoBanner(
            emoji: '📞',
            text: 'Still abroad? Call our 24×7 travel assistance',
          ),
          const SizedBox(height: 22),
          const FieldLabel('Trip Dates'),
          AppTextField(
            controller: _datesCtrl,
            hint: 'Select dates',
            readOnly: true,
            onTap: _pickDates,
          ),
          const SizedBox(height: 22),
          const FieldLabel('Brief description'),
          TextField(
            controller: _descCtrl,
            maxLines: 4,
            style: TextStyle(fontSize: 16, color: context.textPrimary),
            decoration: InputDecoration(
              hintText: 'Describe what happened...',
              hintStyle: TextStyle(color: context.textSecondary),
              filled: true,
              fillColor: context.chipBg,
              contentPadding: const EdgeInsets.all(18),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: context.cardBorder),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: context.cardBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: context.accent, width: 1.6),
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
