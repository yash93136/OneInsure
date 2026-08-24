import 'package:flutter/material.dart';
import 'package:oneinsure/models/family_member.dart';
import 'package:oneinsure/theme/app_theme.dart';

class AddMemberSheet extends StatefulWidget {
  final Relationship initialRelationship;
  const AddMemberSheet({super.key, this.initialRelationship = Relationship.other});

  @override
  State<AddMemberSheet> createState() => _AddMemberSheetState();
}

class _AddMemberSheetState extends State<AddMemberSheet> {
  late Relationship _relationship = widget.initialRelationship;
  final _nameCtrl = TextEditingController();
  final _mobileCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _mobileCtrl.dispose();
    super.dispose();
  }

  bool get _canSave => _nameCtrl.text.trim().isNotEmpty;

  void _save() {
    if (!_canSave) return;
    final member = FamilyMember(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameCtrl.text.trim(),
      relationship: _relationship,
    );
    Navigator.pop(context, member);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: DraggableScrollableSheet(
        initialChildSize: 0.78,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) {
          return Container(
            decoration: BoxDecoration(
              color: context.card,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            ),
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: context.cardBorder,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Add ${_relationship.label}',
                      style: TextStyle(
                        color: context.textPrimary,
                        fontWeight: FontWeight.w800,
                        fontSize: 24,
                      ),
                    ),
                    _CloseButton(onTap: () => Navigator.pop(context)),
                  ],
                ),
                const SizedBox(height: 24),

                // Photo picker
                Center(
                  child: InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(50),
                    child: Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: context.chipBg,
                        border: Border.all(
                          color: context.textSecondary.withOpacity(0.4),
                          style: BorderStyle.solid,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.camera_alt_outlined, color: context.textSecondary),
                          const SizedBox(height: 4),
                          Text(
                            'Photo',
                            style: TextStyle(color: context.textSecondary, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 28),

                _FieldLabel('FULL NAME *'),
                const SizedBox(height: 8),
                _RoundedField(
                  controller: _nameCtrl,
                  hint: 'Enter full name',
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 20),

                _FieldLabel('MOBILE NUMBER'),
                const SizedBox(height: 8),
                _RoundedField(
                  controller: _mobileCtrl,
                  hint: '10-digit number (optional)',
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 20),

                _FieldLabel('RELATIONSHIP'),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final r in Relationship.values)
                      _RelationshipChip(
                        relationship: r,
                        selected: r == _relationship,
                        onTap: () => setState(() => _relationship = r),
                      ),
                  ],
                ),
                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _canSave ? _save : null,
                    icon: Icon(Icons.check, color: context.onAccent),
                    label: Text(
                      'Save Member',
                      style: TextStyle(
                        color: context.onAccent,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.accent,
                      disabledBackgroundColor: context.accent.withOpacity(0.4),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CloseButton extends StatelessWidget {
  final VoidCallback onTap;
  const _CloseButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.chipBg,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(Icons.close, color: context.textPrimary, size: 20),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: context.textSecondary,
        fontWeight: FontWeight.w600,
        fontSize: 12.5,
        letterSpacing: 0.5,
      ),
    );
  }
}

class _RoundedField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;

  const _RoundedField({
    required this.controller,
    required this.hint,
    this.keyboardType,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      onChanged: onChanged,
      style: TextStyle(color: context.textPrimary, fontSize: 16),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: context.textSecondary.withOpacity(0.7)),
        filled: true,
        fillColor: context.chipBg,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class _RelationshipChip extends StatelessWidget {
  final Relationship relationship;
  final bool selected;
  final VoidCallback onTap;

  const _RelationshipChip({
    required this.relationship,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: context.chipBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? context.accent : context.cardBorder,
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Text(
          relationship.label,
          style: TextStyle(
            color: selected ? context.accent : context.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}