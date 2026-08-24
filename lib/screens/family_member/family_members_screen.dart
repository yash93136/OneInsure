import 'package:flutter/material.dart';
import 'package:oneinsure/models/family_member.dart';
import 'package:oneinsure/theme/app_theme.dart';

import 'add_member_sheet.dart';
import 'member_detail_screen.dart';


class FamilyMembersScreen extends StatefulWidget {
  const FamilyMembersScreen({super.key});

  @override
  State<FamilyMembersScreen> createState() => _FamilyMembersScreenState();
}

class _FamilyMembersScreenState extends State<FamilyMembersScreen> {
  late List<FamilyMember> members = demoFamily();

  void _openAddMember(Relationship relationship) async {
    final newMember = await showModalBottomSheet<FamilyMember>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddMemberSheet(initialRelationship: relationship),
    );
    if (newMember != null) {
      setState(() => members = [...members, newMember]);
    }
  }

  void _openDetail(FamilyMember member) async {
    final updated = await Navigator.push<FamilyMember>(
      context,
      MaterialPageRoute(builder: (_) => MemberDetailScreen(member: member)),
    );
    if (updated != null) {
      setState(() {
        final i = members.indexWhere((m) => m.id == updated.id);
        if (i != -1) members[i] = updated;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final trackedCount = members.length;

    return Scaffold(
      backgroundColor: context.bg,
      appBar: AppBar(
        backgroundColor: context.bg,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: _RoundIconButton(
            icon: Icons.arrow_back,
            onTap: () => Navigator.maybePop(context),
          ),
        ),
        title: Text(
          'Family Members',
          style: TextStyle(
            color: context.textPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          // ---- Members list card ----
          _Card(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (int i = 0; i < members.length; i++) ...[
                  _MemberTile(
                    member: members[i],
                    onTap: () => _openDetail(members[i]),
                  ),
                  if (i != members.length - 1)
                    Divider(
                      height: 1,
                      color: context.cardBorder,
                      indent: 16,
                      endIndent: 16,
                    ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ---- Add a member ----
          Text(
            'Add a member',
            style: TextStyle(
              color: context.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (final r in Relationship.values) ...[
                Expanded(
                  child: _AddMemberChip(
                    relationship: r,
                    onTap: () => _openAddMember(r),
                  ),
                ),
                if (r != Relationship.values.last) const SizedBox(width: 10),
              ],
            ],
          ),
          const SizedBox(height: 24),

          // ---- Family coverage card ----
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('🛡️', style: TextStyle(fontSize: 20)),
                    const SizedBox(width: 8),
                    Text(
                      'Family Coverage',
                      style: TextStyle(
                        color: context.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  '$trackedCount members tracked · Add everyone to get a '
                  'complete family protection score.',
                  style: TextStyle(color: context.textSecondary, fontSize: 14, height: 1.4),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.add, color: context.accent, size: 18),
                    label: Text(
                      'Improve Family Coverage',
                      style: TextStyle(
                        color: context.accent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: context.accent.withOpacity(0.5)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Reusable pieces
// ---------------------------------------------------------------------------

class _RoundIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _RoundIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.card,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: context.textPrimary, size: 20),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  const _Card({required this.child, this.padding = const EdgeInsets.all(18)});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.cardBorder),
      ),
      child: child,
    );
  }
}

class _MemberTile extends StatelessWidget {
  final FamilyMember member;
  final VoidCallback onTap;
  const _MemberTile({required this.member, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            _Avatar(member: member, size: 52),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    member.name,
                    style: TextStyle(
                      color: context.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    member.subtitle,
                    style: TextStyle(color: context.textSecondary, fontSize: 13.5),
                  ),
                ],
              ),
            ),
            if (member.isPrimary)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: context.accent.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: context.accent.withOpacity(0.4)),
                ),
                child: Text(
                  'You',
                  style: TextStyle(
                    color: context.accent,
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                  ),
                ),
              )
            else
              Icon(Icons.chevron_right, color: context.textSecondary),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final FamilyMember member;
  final double size;
  const _Avatar({required this.member, this.size = 48});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size / 2),
      child: member.photoUrl != null
          ? Image.network(
              member.photoUrl!,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _fallback(context),
            )
          : _fallback(context),
    );
  }

  Widget _fallback(BuildContext context) {
    return Container(
      width: size,
      height: size,
      color: context.chipBg,
      alignment: Alignment.center,
      child: Text(member.relationship.emoji, style: TextStyle(fontSize: size * 0.45)),
    );
  }
}

class _AddMemberChip extends StatelessWidget {
  final Relationship relationship;
  final VoidCallback onTap;
  const _AddMemberChip({required this.relationship, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: context.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: context.cardBorder),
            ),
            alignment: Alignment.center,
            child: Text(relationship.emoji, style: const TextStyle(fontSize: 24)),
          ),
          const SizedBox(height: 8),
          Text(
            relationship.label,
            style: TextStyle(color: context.textSecondary, fontSize: 12.5),
          ),
        ],
      ),
    );
  }
}