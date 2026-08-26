import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../theme/theme_controller.dart';

class PolicyDetailScreen extends StatelessWidget {
  const PolicyDetailScreen({super.key});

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
                  _policyCard(context),
                  const SizedBox(height: 16),
                  _insightCard(context),
                  const SizedBox(height: 16),
                  _renewalCard(context),
                  const SizedBox(height: 16),
                  _keyDetailsCard(context),
                  const SizedBox(height: 16),
                  _documentsCard(context),
                  const SizedBox(height: 16),
                  _claimButton(context),
                  const SizedBox(height: 12),
                  _advisorButton(context),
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
          _squareButton(
            context,
            icon: Icons.arrow_back_rounded,
            onTap: () => Navigator.maybePop(context),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              'Health Insurance',
              style: TextStyle(
                color: context.textPrimary,
                fontWeight: FontWeight.w800,
                fontSize: 21,
              ),
            ),
          ),
          _talkToAdvisorPill(context),
          const SizedBox(width: 8),
          _squareButton(
            context,
            icon: context.isDark
                ? Icons.light_mode_rounded
                : Icons.dark_mode_rounded,
            onTap: () {
    context.read<ThemeController>().toggle();
  },
          ),
        ],
      ),
    );
  }

  Widget _talkToAdvisorPill(BuildContext context) {
    return Material(
      color: context.card,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: context.cardBorder),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.call_outlined, size: 15, color: context.textPrimary),
              const SizedBox(width: 6),
              Text(
                'Talk to advisor',
                style: TextStyle(
                  color: context.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _squareButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: 44,
      height: 44,
      child: Material(
        color: context.card,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Icon(icon, color: context.textPrimary, size: 20),
        ),
      ),
    );
  }

  Widget _policyCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: context.bg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text('🏥', style: TextStyle(fontSize: 24)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            'Star Health Family Floater',
                            style: TextStyle(
                              color: context.textPrimary,
                              fontWeight: FontWeight.w800,
                              fontSize: 17,
                              height: 1.25,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _statusPill(context, 'Expiring'),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Star Health Insurance',
                      style:
                          TextStyle(color: context.textSecondary, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Divider(height: 1, color: context.cardBorder),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _infoCell(context, 'POLICY NUMBER', 'SH/2024/FH/0012345...'),
              ),
              SizedBox(
                  height: 40,
                  child: VerticalDivider(color: context.cardBorder, width: 24)),
              Expanded(
                child: _infoCell(context, 'COVER AMOUNT', '₹10 L',
                    valueColor: context.accent),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Divider(height: 1, color: context.cardBorder),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _infoCell(context, 'PREMIUM', '₹25K', suffix: '/yr'),
              ),
              SizedBox(
                  height: 40,
                  child: VerticalDivider(color: context.cardBorder, width: 24)),
              Expanded(child: _infoCell(context, 'TYPE', 'Health')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusPill(BuildContext context, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration:
              BoxDecoration(shape: BoxShape.circle, color: AppTheme.warning),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style:  TextStyle(
            color: AppTheme.warning,
            fontWeight: FontWeight.w700,
            fontSize: 12.5,
          ),
        ),
      ],
    );
  }

  Widget _infoCell(
    BuildContext context,
    String label,
    String value, {
    Color? valueColor,
    String? suffix,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: context.textSecondary,
            fontWeight: FontWeight.w700,
            fontSize: 11,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: 6),
        RichText(
          text: TextSpan(
            style: TextStyle(
              color: valueColor ?? context.textPrimary,
              fontWeight: FontWeight.w800,
              fontSize: 19,
            ),
            children: [
              TextSpan(text: value),
              if (suffix != null)
                TextSpan(
                  text: suffix,
                  style: TextStyle(
                    color: context.textSecondary,
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  // Dark theme: plain card. Light theme: accent-tinted gradient highlight
  // (matches the reference screenshots).
  Widget _insightCard(BuildContext context) {
    final isDark = context.isDark;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? context.card : null,
        gradient: isDark
            ? null
            : LinearGradient(
                colors: [
                  context.accent.withOpacity(0.22),
                  context.accent.withOpacity(0.45),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
        borderRadius: BorderRadius.circular(20),
        border: isDark ? Border.all(color: context.cardBorder) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('✨', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Text(
                'What you actually have',
                style: TextStyle(
                  color: context.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'This policy covers your family for hospitalisation up to ₹10 L '
            'per year. Pre & post-hospitalisation expenses are covered for '
            '30 and 60 days respectively. Room rent is capped at single '
            'private AC room. Waiting period for pre-existing conditions '
            'ends in ~8 months.',
            style: TextStyle(
              color: context.textPrimary.withOpacity(0.8),
              height: 1.5,
              fontSize: 13.5,
            ),
          ),
          const SizedBox(height: 14),
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () {},
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isDark
                        ? context.accent.withOpacity(0.5)
                        : Colors.white.withOpacity(0.6),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('✨',
                        style: TextStyle(
                            fontSize: 13,
                            color: isDark ? context.accent : Colors.white)),
                    const SizedBox(width: 6),
                    Text(
                      'Ask Sahay about this',
                      style: TextStyle(
                        color: isDark ? context.accent : Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _renewalCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.warning.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.autorenew_rounded,
                  color: AppTheme.warning, size: 18),
              const SizedBox(width: 8),
              Text(
                'Renewal',
                style: TextStyle(
                  color: context.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: context.bg,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Expired',
                        style: TextStyle(
                          color: AppTheme.warning,
                          fontWeight: FontWeight.w800,
                          fontSize: 22,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text('Remaining',
                          style: TextStyle(
                              color: context.textSecondary, fontSize: 12)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: context.bg,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'DUE DATE',
                        style: TextStyle(
                          color: context.textSecondary,
                          fontWeight: FontWeight.w700,
                          fontSize: 10.5,
                          letterSpacing: 0.4,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '15 August 2025',
                        style: TextStyle(
                          color: context.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: context.accent,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Renew Now — ₹25K/yr',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _keyDetailsCard(BuildContext context) {
    final rows = [
      ('Started', '15 August 2024', Icons.calendar_today_outlined),
      ('Nominee', 'Priya Sharma', Icons.person_outline_rounded),
      ('Source', 'Star Health Website', Icons.verified_user_outlined),
      ('Helpline', '1800-103-4477', Icons.call_outlined),
    ];
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Key Details',
            style: TextStyle(
              color: context.textPrimary,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < rows.length; i++) ...[
            _keyDetailRow(context, rows[i].$3, rows[i].$1, rows[i].$2),
            if (i != rows.length - 1)
              Divider(height: 24, color: context.cardBorder),
          ],
        ],
      ),
    );
  }

  Widget _keyDetailRow(
      BuildContext context, IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: context.textSecondary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(label,
              style: TextStyle(color: context.textSecondary, fontSize: 14)),
        ),
        Text(
          value,
          style: TextStyle(
            color: context.textPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _documentsCard(BuildContext context) {
    final docs = ['policy_document.pdf', 'welcome_letter.pdf'];
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Documents',
            style: TextStyle(
              color: context.textPrimary,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 12),
          for (final doc in docs) ...[
            _documentRow(context, doc),
            if (doc != docs.last) const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }

  Widget _documentRow(BuildContext context, String fileName) {
    return Material(
      color: context.bg,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              Icon(Icons.description_outlined, color: context.accent, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  fileName,
                  style: TextStyle(
                    color: context.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
              Icon(Icons.chevron_right_rounded,
                  color: context.textSecondary, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _claimButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: context.cardBorder),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        icon: Icon(Icons.description_outlined, color: context.textPrimary, size: 18),
        label: Text(
          'File a Claim on This Policy',
          style: TextStyle(color: context.textPrimary, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Widget _advisorButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton.icon(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: context.accent,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        icon: const Icon(Icons.shield_outlined, size: 18),
        label: const Text(
          'Get Reviewed by an Advisor — Free',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14.5),
        ),
      ),
    );
  }
}
