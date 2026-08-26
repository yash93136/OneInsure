import 'package:flutter/material.dart';
import 'package:oneinsure/models/document_item.dart';
import 'package:oneinsure/models/family_member.dart' ;
import 'package:oneinsure/screens/policy/add_policy_screen.dart';
import 'package:oneinsure/theme/app_theme.dart';



class MemberDetailScreen extends StatelessWidget {
  final FamilyMember member;
  const MemberDetailScreen({super.key, required this.member});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: AppBar(
        backgroundColor: context.bg,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: _RoundIconButton(
            icon: Icons.arrow_back,
            onTap: () => Navigator.maybePop(context, member),
          ),
        ),
        title: Text(
          member.name,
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
          // ---- Profile summary card ----
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _Avatar(member: member, size: 64),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            member.name,
                            style: TextStyle(
                              color: context.textPrimary,
                              fontWeight: FontWeight.w800,
                              fontSize: 22,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            member.subtitle,
                            style: TextStyle(
                              color: context.textSecondary,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _StatBadge(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              member.kycDone
                                  ? Icons.verified_user
                                  : Icons.error_outline,
                              size: 16,
                              color: member.kycDone
                                  ? AppTheme.success
                                  : context.textSecondary,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              member.kycDone ? 'KYC Done' : 'KYC Pending',
                              style: TextStyle(
                                color: member.kycDone
                                    ? AppTheme.success
                                    : context.textSecondary,
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                        tint: member.kycDone ? AppTheme.successBg : null,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StatBadge(
                        child: Column(
                          children: [
                            Text(
                              'POLICIES',
                              style: TextStyle(
                                color: context.textSecondary,
                                fontSize: 10.5,
                                letterSpacing: 0.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${member.policies.length}',
                              style: TextStyle(
                                color: context.textPrimary,
                                fontWeight: FontWeight.w800,
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StatBadge(
                        child: Column(
                          children: [
                            Text(
                              'CLAIMS',
                              style: TextStyle(
                                color: context.textSecondary,
                                fontSize: 10.5,
                                letterSpacing: 0.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${member.claims}',
                              style: TextStyle(
                                color: context.textPrimary,
                                fontWeight: FontWeight.w800,
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          // ---- Policies header ----
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Policies',
                style: TextStyle(
                  color: context.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: 19,
                ),
              ),
              _OutlinedPillButton(label: 'Add Policy', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddPolicyScreen()))),
            ],
          ),
          const SizedBox(height: 12),

          if (member.policies.isEmpty)
            _EmptyPoliciesCard(name: member.name)
          else
            Column(
              children: [
                for (final p in member.policies) ...[
                  _PolicyCard(policy: p),
                  const SizedBox(height: 12),
                ],
              ],
            ),

          const SizedBox(height: 10),

          // ---- Quick actions ----
          Row(
            children: [
              Expanded(
                child: _ActionCard(
                  emoji: '📋',
                  title: 'File a Claim',
                  subtitle: 'Raise a claim on any policy',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ActionCard(
                  emoji: '💰',
                  title: 'Get a Quote',
                  subtitle: 'Compare plans for them',
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),

          // ---- Documents ----
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.description_outlined, color: context.accent, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      'Documents',
                      style: TextStyle(
                        color: context.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                if (member.documents.isEmpty)
                  Text(
                    'No documents uploaded yet.',
                    style: TextStyle(color: context.textSecondary, fontSize: 14),
                  )
                else
                  for (final d in member.documents) ...[
                    _DocumentRow(document: d),
                    Divider(height: 20, color: context.cardBorder),
                  ],
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => (){},
                    // Navigator.of(context).push(MaterialPageRoute(builder: (_) => const UploadDocumentScreen())
                    // ),
                    icon: Icon(Icons.add, color: context.accent, size: 18),
                    label: Text(
                      'Upload Document',
                      style: TextStyle(color: context.accent, fontWeight: FontWeight.w600),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: context.cardBorder),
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

class _Avatar extends StatelessWidget {
  final FamilyMember member;
  final double size;
  const _Avatar({required this.member, this.size = 48});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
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

class _StatBadge extends StatelessWidget {
  final Widget child;
  final Color? tint;
  const _StatBadge({required this.child, this.tint});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: tint ?? context.chipBg,
        borderRadius: BorderRadius.circular(14),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}

class _OutlinedPillButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _OutlinedPillButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(Icons.add, size: 16, color: context.accent),
      label: Text(
        label,
        style: TextStyle(color: context.accent, fontWeight: FontWeight.w600, fontSize: 13.5),
      ),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: context.accent.withOpacity(0.5)),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}

class _EmptyPoliciesCard extends StatelessWidget {
  final String name;
  const _EmptyPoliciesCard({required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.cardBorder, style: BorderStyle.solid),
      ),
      child: Column(
        children: [
          const Text('🛡️', style: TextStyle(fontSize: 40)),
          const SizedBox(height: 14),
          Text(
            'No policies yet',
            style: TextStyle(
              color: context.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Add a policy to track $name's coverage and never miss a renewal.",
            textAlign: TextAlign.center,
            style: TextStyle(color: context.textSecondary, fontSize: 14, height: 1.4),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddPolicyScreen())),
              icon: Icon(Icons.add, color: context.onAccent),
              label: Text(
                'Add Policy',
                style: TextStyle(color: context.onAccent, fontWeight: FontWeight.w700),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: context.accent,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PolicyCard extends StatelessWidget {
  final PolicyItem policy;
  const _PolicyCard({required this.policy});

  IconData get _icon => policy.type.toLowerCase().contains('health')
      ? Icons.local_hospital_outlined
      : Icons.shield_outlined;

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: context.chipBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Icon(_icon, color: context.accent, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      policy.name,
                      style: TextStyle(
                        color: context.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 15.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${policy.provider} · ${policy.type}',
                      style: TextStyle(color: context.textSecondary, fontSize: 13),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: context.textSecondary),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _MiniStat(label: 'COVER', value: policy.cover),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _MiniStat(
                  label: 'RENEWS',
                  value: policy.renewsOn,
                  icon: Icons.calendar_today_outlined,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;
  const _MiniStat({required this.label, required this.value, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: context.chipBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: context.textSecondary,
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 13, color: context.textSecondary),
                const SizedBox(width: 5),
              ],
              Text(
                value,
                style: TextStyle(
                  color: context.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 14.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  const _ActionCard({required this.emoji, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(20),
      child: _Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                color: context.textPrimary,
                fontWeight: FontWeight.w700,
                fontSize: 15.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(color: context.textSecondary, fontSize: 12.5, height: 1.3),
            ),
          ],
        ),
      ),
    );
  }
}

class _DocumentRow extends StatelessWidget {
  final DocumentItem document;
  const _DocumentRow({required this.document});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: document.verified ? AppTheme.success : context.textSecondary,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            document.name,
            style: TextStyle(
              color: context.textPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
        ),
        if (document.verified)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: AppTheme.successBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Verified',
              style: TextStyle(
                color: AppTheme.success,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }
}