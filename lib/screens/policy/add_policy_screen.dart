import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../theme/theme_controller.dart';
import '../../widgets/dashed_border_box.dart';

class AddPolicyScreen extends StatefulWidget {
  const AddPolicyScreen({super.key});

  @override
  State<AddPolicyScreen> createState() => _AddPolicyScreenState();
}

class _AddPolicyScreenState extends State<AddPolicyScreen> {
  int _expandedIndex = -1; // -1 = sab collapsed
  bool _documentScanned = false;
  DateTime? _renewalDate;

  void _toggle(int index) {
    setState(() {
      _expandedIndex = _expandedIndex == index ? -1 : index;
      if (index != 0) _documentScanned = false;
    });
  }

  String _formatDate(DateTime d) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  Future<void> _pickRenewalDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _renewalDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 15),
      builder: (context, child) {
        // Date picker ko app ke accent/dark-light theme se match karo
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: context.accent,
                  onPrimary: Colors.white,
                  surface: context.card,
                  onSurface: context.textPrimary,
                ),
            dialogBackgroundColor: context.card,
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => _renewalDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _header(context),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                children: [
                  const SizedBox(height: 12),
                  const Center(child: Text('📁', style: TextStyle(fontSize: 48))),
                  const SizedBox(height: 18),
                  Text(
                    'Add a Policy to Your Vault',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: context.textPrimary,
                      fontWeight: FontWeight.w800,
                      fontSize: 23,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "All your covers, in one safe place. Pick how you'd "
                    'like to add.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: context.textSecondary, height: 1.4),
                  ),
                  const SizedBox(height: 24),
                  _sectionCard(
                    context,
                    index: 0,
                    emoji: '📷',
                    title: 'Scan a Policy Document',
                    subtitle: "Point your camera at any insurance document "
                        "and we'll read the details.",
                    tag: 'Fastest',
                    tagColor: AppTheme.success,
                    expandedChild: _scanContent(context),
                  ),
                  const SizedBox(height: 16),
                  _sectionCard(
                    context,
                    index: 1,
                    emoji: '🔗',
                    title: 'Import from eIA',
                    subtitle: 'Connect your e-Insurance Account to '
                        'auto-import all linked policies.',
                    tag: 'Recommended',
                    tagColor: context.accent,
                    expandedChild: _importContent(context),
                  ),
                  const SizedBox(height: 16),
                  _sectionCard(
                    context,
                    index: 2,
                    emoji: '✍️',
                    title: 'Type it in Yourself',
                    subtitle: 'Enter your policy details manually — takes '
                        'about 2 minutes.',
                    expandedChild: _manualForm(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      child: Row(
        children: [
          SizedBox(
            width: 44,
            height: 44,
            child: Material(
              color: context.card,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => Navigator.maybePop(context),
                child:
                    Icon(Icons.arrow_back_rounded, color: context.textPrimary, size: 20),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              'Add a Policy',
              style: TextStyle(
                color: context.textPrimary,
                fontWeight: FontWeight.w800,
                fontSize: 21,
              ),
            ),
          ),
          SizedBox(
            width: 44,
            height: 44,
            child: Material(
              color: context.card,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
              onTap: () {
    context.read<ThemeController>().toggle();
  },
                child: Icon(
                  context.isDark
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  color: context.textPrimary,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Poora card box tappable hai (header + padding + khaali space) —
  /// tap karne se expand/collapse hota hai. Andar ke content
  /// (form fields, buttons) pe tap karne se card collapse nahi hoga,
  /// kyunki wo tap ek "absorbing" GestureDetector se catch ho jaata hai.
  Widget _sectionCard(
    BuildContext context, {
    required int index,
    required String emoji,
    required String title,
    required String subtitle,
    required Widget expandedChild,
    String? tag,
    Color? tagColor,
  }) {
    final expanded = _expandedIndex == index;

    return Container(
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: expanded ? context.accent.withOpacity(0.5) : context.cardBorder,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _toggle(index),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(emoji, style: const TextStyle(fontSize: 24)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  title,
                                  style: TextStyle(
                                    color: context.textPrimary,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15.5,
                                  ),
                                ),
                              ),
                              if (tag != null) ...[
                                const SizedBox(width: 8),
                                Text(
                                  tag,
                                  style: TextStyle(
                                    color: tagColor,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            subtitle,
                            style: TextStyle(
                              color: context.textSecondary,
                              fontSize: 12.5,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      expanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      color: context.textSecondary,
                    ),
                  ],
                ),
                AnimatedCrossFade(
                  firstChild: const SizedBox(width: double.infinity),
                  secondChild: Padding(
                    padding: const EdgeInsets.only(top: 18),
                    // Yeh taps ko yahin absorb kar leta hai taaki andar
                    // form field ya button dabane se poora card collapse
                    // na ho jaaye.
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {},
                      child: expandedChild,
                    ),
                  ),
                  crossFadeState:
                      expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 220),
                  sizeCurve: Curves.easeInOut,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _scanContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Scan document box
        Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => setState(() => _documentScanned = true),
            child: DashedBorderBox(
              color: context.accent,
              child: SizedBox(
                width: double.infinity,
                height: 180,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.photo_camera_outlined,
                      color: context.accent,
                      size: 32,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Tap to scan document',
                      style: TextStyle(
                        color: context.accent,
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'PDF, JPG, or PNG — up to 10MB',
                      style: TextStyle(
                        color: context.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        // Scanned success message
        if (_documentScanned) ...[
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
            decoration: BoxDecoration(
              color: AppTheme.success.withOpacity(0.10),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppTheme.success.withOpacity(0.25)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_rounded, color: AppTheme.success, size: 19),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Document scanned — details filled automatically',
                    style: TextStyle(
                      color: AppTheme.success,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      height: 1.45,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Auto-filled fields (read-only display)
          _scanFormField(context, label: 'Insurer', value: 'HDFC ERGO General Insurance'),
          _scanFormField(context, label: 'Policy Number', value: 'HE/2024/HR/34521890'),
          _scanFormField(context, label: 'Type of Cover', value: 'health'),
          _scanFormField(context, label: 'Sum Insured (₹)', value: '500000'),
          _scanFormField(context, label: 'Yearly Premium (₹)', value: '12500'),

          // Renewal Date — ab yeh ek real date picker hai
          _dateField(context, label: 'Renewal Date'),

          const SizedBox(height: 2),
          _saveButton(context, 'Save to My Vault'),
        ],
      ],
    );
  }

  Widget _scanFormField(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: context.textSecondary,
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            height: 66,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: context.bg,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: context.cardBorder, width: 1),
            ),
            child: Text(
              value,
              style: TextStyle(
                color: context.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Tap karne par native date picker khulta hai — Renewal Date ke
  /// liye ab plain text box nahi, real date selection hai.
  Widget _dateField(BuildContext context, {required String label}) {
    final hasDate = _renewalDate != null;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: context.textSecondary, fontSize: 13)),
          const SizedBox(height: 6),
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: _pickRenewalDate,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: context.bg,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: context.cardBorder),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        hasDate ? _formatDate(_renewalDate!) : 'Select renewal date',
                        style: TextStyle(
                          color: hasDate
                              ? context.textPrimary
                              : context.textSecondary.withOpacity(0.7),
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Icon(Icons.calendar_today_rounded, size: 17, color: context.textSecondary),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _importContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: context.bg, borderRadius: BorderRadius.circular(14)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'YOUR EIA ACCOUNT',
                style: TextStyle(
                  color: context.textSecondary,
                  fontWeight: FontWeight.w700,
                  fontSize: 10.5,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '1234 5678 9012 3456',
                style: TextStyle(
                    color: context.textPrimary, fontWeight: FontWeight.w800, fontSize: 17),
              ),
              const SizedBox(height: 2),
              Text('2 policies found · NSDL',
                  style: TextStyle(color: context.textSecondary, fontSize: 12.5)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _linkedPolicyRow(
          context,
          emoji: '🏠',
          title: 'SBI General — Home',
          subtitle: 'SBI/H/2024/0012345 · Cover ₹50L',
        ),
        const SizedBox(height: 10),
        _linkedPolicyRow(
          context,
          emoji: '✈️',
          title: 'Tata AIG — Travel',
          subtitle: 'TAIG/TR/00034561 · Cover ₹25L',
        ),
      ],
    );
  }

  Widget _linkedPolicyRow(
    BuildContext context, {
    required String emoji,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: context.bg, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        color: context.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 14)),
                const SizedBox(height: 2),
                Text(subtitle, style: TextStyle(color: context.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton.icon(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: context.accent.withOpacity(0.5)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            icon: Icon(Icons.link_rounded, size: 15, color: context.accent),
            label: Text('Link',
                style: TextStyle(
                    color: context.accent, fontWeight: FontWeight.w700, fontSize: 12.5)),
          ),
        ],
      ),
    );
  }

  Widget _manualForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _formField(context, label: 'Insurer', hint: 'e.g. Star Health Insurance'),
        _formField(context, label: 'Policy Number', hint: 'e.g. SH/2024/FH/00123456'),
        _formField(context, label: 'Type of Cover', hint: 'e.g. Health, Term, Car'),
        _formField(context, label: 'Sum Insured (₹)', hint: 'e.g. 500000'),
        _formField(context, label: 'Yearly Premium (₹)', hint: 'e.g. 12500'),

        // Renewal Date — ab yeh bhi real date picker hai
        _dateField(context, label: 'Renewal Date'),

        const SizedBox(height: 6),
        _saveButton(context, 'Save to My Vault'),
      ],
    );
  }

  Widget _formField(
    BuildContext context, {
    required String label,
    String? hint,
    String? initialValue,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: context.textSecondary, fontSize: 13)),
          const SizedBox(height: 6),
          TextFormField(
            initialValue: initialValue,
            style: TextStyle(color: context.textPrimary),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: context.textSecondary.withOpacity(0.6)),
              filled: true,
              fillColor: context.bg,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: context.cardBorder),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: context.cardBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: context.accent),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _saveButton(BuildContext context, String label) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: context.accent,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
      ),
    );
  }
}