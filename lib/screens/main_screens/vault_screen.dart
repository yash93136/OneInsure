import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../policy/add_policy_screen.dart';

class PolicyItem {
  final String emoji;
  final String name;
  final String issuer;
  final String status; // Active | Expiring Soon | Expired
  final String cover;
  final String premium;
  final String renewsOn;
  final String addedBy;

  const PolicyItem({
    required this.emoji,
    required this.name,
    required this.issuer,
    required this.status,
    required this.cover,
    required this.premium,
    required this.renewsOn,
    required this.addedBy,
  });
}

class VaultScreen extends StatefulWidget {
  const VaultScreen({super.key});

  @override
  State<VaultScreen> createState() => _VaultScreenState();
}

class _VaultScreenState extends State<VaultScreen> {
  String _category = 'All';
  String _status = 'Any Status';

  final List<PolicyItem> _policies = const [
    PolicyItem(
      emoji: '🏥',
      name: 'Star Health Family Floater',
      issuer: 'Star Health Insurance',
      status: 'Expiring Soon',
      cover: '₹10 L',
      premium: '₹25K/yr',
      renewsOn: '15 Aug 2025',
      addedBy: 'Arjun',
    ),
    PolicyItem(
      emoji: '🛡️',
      name: 'HDFC Life Click 2 Protect',
      issuer: 'HDFC Life Insurance',
      status: 'Active',
      cover: '₹1.0 Cr',
      premium: '₹18K/yr',
      renewsOn: '22 Mar 2026',
      addedBy: 'Arjun',
    ),
    PolicyItem(
      emoji: '🚗',
      name: 'Bajaj Allianz Car Insurance',
      issuer: 'Bajaj Allianz General',
      status: 'Active',
      cover: '₹8 L',
      premium: '₹12K/yr',
      renewsOn: '30 Nov 2025',
      addedBy: 'Arjun',
    ),
    PolicyItem(
      emoji: '🏍️',
      name: 'ICICI Lombard Two Wheeler',
      issuer: 'ICICI Lombard General',
      status: 'Expired',
      cover: '₹80K',
      premium: '₹2K/yr',
      renewsOn: '10 Jun 2024',
      addedBy: 'OneInsure',
    ),
  ];

  Color _statusColor(String status) {
    switch (status) {
      case 'Active':
        return const Color(0xFF34C989);
      case 'Expiring Soon':
        return const Color(0xFFF5A623);
      case 'Expired':
        return const Color(0xFFEF5455);
      default:
        return Colors.grey;
    }
  }

  List<PolicyItem> get _filtered {
    return _policies.where((p) {
      final catOk = _category == 'All' ||
          (_category == 'Health' && p.emoji == '🏥') ||
          (_category == 'Car' && p.emoji == '🚗') ||
          (_category == 'Two-Wheeler' && p.emoji == '🏍️') ||
          (_category == 'Life' && p.emoji == '🛡️');
      final statusOk = _status == 'Any Status' || _status == p.status;
      return catOk && statusOk;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddPolicyScreen()),
        ),
        backgroundColor: context.accent,
        shape: const CircleBorder(),
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Text('Vault',
                  style: TextStyle(
                      color: context.textPrimary,
                      fontSize: 26,
                      fontWeight: FontWeight.w800)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: FilterChipsRow(
                options: const ['All', 'Health', 'Car', 'Two-Wheeler', 'Life'],
                emojiMap: const {
                  'Health': '🏥',
                  'Car': '🚗',
                  'Two-Wheeler': '🏍️',
                  'Life': '🛡️',
                },
                selected: _category,
                onSelected: (v) => setState(() => _category = v),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: FilterChipsRow(
                options: const ['Any Status', 'Active', 'Expiring Soon', 'Expired'],
                selected: _status,
                onSelected: (v) => setState(() => _status = v),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                itemCount: _filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (_, i) => _policyCard(context, _filtered[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _policyCard(BuildContext context, PolicyItem p) {
    return SectionCard(children: [
      Row(
        children: [
          Container(
            width: 46,
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: context.bg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(p.emoji, style: const TextStyle(fontSize: 22)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: context.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(p.issuer,
                    style: TextStyle(color: context.textSecondary, fontSize: 13)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          StatusBadge(label: p.status, color: _statusColor(p.status)),
        ],
      ),
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: _statBox(context, 'COVER', p.cover)),
          const SizedBox(width: 12),
          Expanded(child: _statBox(context, 'PREMIUM', p.premium)),
        ],
      ),
      const SizedBox(height: 14),
      Divider(color: context.cardBorder, height: 1),
      const SizedBox(height: 12),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.calendar_today_rounded, size: 14, color: context.textSecondary),
              const SizedBox(width: 6),
              Text('Renews ${p.renewsOn}',
                  style: TextStyle(color: context.textSecondary, fontSize: 12.5)),
            ],
          ),
          Text('Added by ${p.addedBy}',
              style: TextStyle(color: context.textSecondary, fontSize: 12.5)),
        ],
      ),
    ]);
  }

  Widget _statBox(BuildContext context, String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: context.bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                  color: context.textSecondary,
                  fontSize: 11,
                  letterSpacing: 0.5,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(value,
              style: TextStyle(
                  color: context.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}
