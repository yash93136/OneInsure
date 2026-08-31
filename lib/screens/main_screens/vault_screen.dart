import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oneinsure/widgets/appcolor.dart';
import 'package:oneinsure/widgets/custom_appbar.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../policy/add_policy_screen.dart';

class PolicyItem {
  final String emoji;
  final String name;
  final String issuer;
  final String status;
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
        return AppColors.green;
      case 'Expiring Soon':
        return AppColors.orange;
      case 'Expired':
        return AppColors.red;
      default:
        return AppColors.grayLight;
    }
  }

  List<PolicyItem> get _filtered {
    return _policies.where((p) {
      final catOk =
          _category == 'All' ||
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
        child: const Icon(Icons.add_rounded, color: AppColors.white),
      ),

      appBar: CustomAppBar.simple(text: 'Your Vault', context: context),
      body: Column(
        children: [
          const SizedBox(height: 16),

          // Category Filter
          Padding(
            padding: const EdgeInsets.only(left: 2.0),
            child: FilterChipsRow(
              options: const ['All', 'Health', 'Car', 'Two-Wheeler', 'Life'],
              emojiMap: const {
                'Health': '🏥',
                'Car': '🚗',
                'Two-Wheeler': '🏍️',
                'Life': '🛡️',
              },
              selected: _category,
              onSelected: (v) {
                setState(() => _category = v);
              },
            ),
          ),

          const SizedBox(height: 10),

          // Status Filter
          Padding(
            padding: const EdgeInsets.only(left: 2.0),
            child: FilterChipsRow(
              options: const [
                'Any Status',
                'Active',
                'Expiring Soon',
                'Expired',
              ],
              selected: _status,
              onSelected: (v) {
                setState(() => _status = v);
              },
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
    );
  }

  Widget _policyCard(BuildContext context, PolicyItem p) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.isDark
            ? AppColors
                  .darkNavy // Dark
            : AppColors.whiteOffTone, // Light
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: context.isDark ? AppColors.darknavyblue : AppColors.grayLight,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: context.isDark
                      ? AppColors.darknavyblue
                      : AppColors.whiteOffTone,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: context.isDark
                        ? AppColors.white.withValues(alpha: 0.07)
                        : AppColors.grayLight,
                  ),
                ),
                child: Text(
                  p.emoji,
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.plusJakartaSans(
                        color: context.isDark
                            ? AppColors.whiteOffTone
                            : AppColors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 2),

                    Text(
                      p.issuer,
                      style: GoogleFonts.inter(
                        color: context.textSecondary,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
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

          Divider(
            color: context.isDark
                ? AppColors.white.withValues(alpha: 0.07)
                : AppColors.grayLight,
            height: 1,
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 14,
                    color: context.isDark
                        ? AppColors.slateGray
                        : const Color(0xFFD0D2E8),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Renews ${p.renewsOn}',
                    style: GoogleFonts.inter(
                      color: context.isDark
                          ? AppColors.grayLight
                          : const Color(0xFFD0D2E8),
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),

              Text(
                'Added by ${p.addedBy}',
                style: GoogleFonts.inter(
                  color: context.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statBox(BuildContext context, String label, String value) {
    // Split value into main amount and trailing unit (e.g. "₹25K" + "/yr")
    final slashIndex = value.indexOf('/');
    final hasUnit = slashIndex != -1;
    final amountPart = hasUnit ? value.substring(0, slashIndex) : value;
    final unitPart = hasUnit ? value.substring(slashIndex) : '';

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 15, 0, 15),
      decoration: BoxDecoration(
        color: context.isDark ? AppColors.darknavyblue : AppColors.whiteOffTone,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.isDark
              ? AppColors.white.withValues(alpha: 0.07)
              : AppColors.grayLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              color: AppColors.slateGray,
              fontSize: 10,
              letterSpacing: 0.5,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 4),

          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: amountPart,
                  style: GoogleFonts.plusJakartaSans(
                    color: context.isDark ? AppColors.white : AppColors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (hasUnit)
                  TextSpan(
                    text: unitPart,
                    style: GoogleFonts.plusJakartaSans(
                      color: AppColors.slateGray,
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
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
