import 'package:flutter/material.dart';
import 'package:oneinsure/screens/family_member/family_members_screen.dart';
import '../../theme/app_theme.dart';
import '../../theme/theme_controller.dart';
import '../../widgets/common_widgets.dart';

class ProfileFullScreen extends StatefulWidget {
  const ProfileFullScreen({super.key});

  @override
  State<ProfileFullScreen> createState() => _ProfileFullScreenState();
}

class _ProfileFullScreenState extends State<ProfileFullScreen> {
  bool _renewalReminders = true;
  bool _claimUpdates = true;
  bool _learningNudges = false;
  bool _biometric = true;
  bool _digiLocker = false;
  bool _accountAggregator = true;
  String _language = 'EN';
  
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          children: [
            
            Text(
              'Profile',
              style: TextStyle(
                color: context.textPrimary,
                fontSize: 26,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 18),

            // User card
            SectionCard(
              children: [
                Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: context.accent, width: 3),
                      ),
                      child: ClipOval(
                        child: Image.network(
                          'https://i.pravatar.cc/150?img=12',
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Arjun Sharma',
                          style: TextStyle(
                            color: context.textPrimary,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '+91 98765 43210',
                          style: TextStyle(
                            color: context.textSecondary,
                            fontSize: 13.5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _pill(
                      context,
                      Icons.verified_rounded,
                      'KYC Verified',
                      const Color(0xFF34C989),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _pill(
                        context,
                        Icons.link_rounded,
                        'eIA Linked 12345678...',
                        context.accent,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Family
           SectionCard(
             children: [
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Text(
                     'Family',
                     style: TextStyle(
                       color: context.textPrimary,
                       fontSize: 16,
                       fontWeight: FontWeight.w700,
                     ),
                   ),
                   Text(
                     '4 members',
                     style: TextStyle(
                       color: context.textSecondary,
                       fontSize: 13,
                     ),
                   ),
                 ],
               ),
               const SizedBox(height: 14),
               _familyRow(
                 context,
                 'Arjun Sharma',
                 'Primary account holder',
                 showArrow: false,
               ),
               _familyRow(context, 'Priya Sharma', 'Spouse · 34 yrs'),
               _familyRow(context, 'Rohan Sharma', 'Son · 8 yrs'),
               _familyRow(context, 'Meena Sharma', 'Mother · 62 yrs'),
               const SizedBox(height: 4),
               SizedBox(
                 width: double.infinity,
                 height: 50,
                 child: OutlinedButton.icon(
                   onPressed: () => Navigator.of(context).push(
                     MaterialPageRoute(
                       builder: (_) => const FamilyMembersScreen(),
                     ),
                   ),
                   style: OutlinedButton.styleFrom(
                     side: BorderSide(color: context.cardBorder),
                     shape: RoundedRectangleBorder(
                       borderRadius: BorderRadius.circular(14),
                     ),
                   ),
                   icon: Icon(
                     Icons.add_rounded,
                     color: context.textPrimary,
                     size: 18,
                   ),
                   label: Text(
                     'Add a family member',
                     style: TextStyle(
                       color: context.textPrimary,
                       fontWeight: FontWeight.w600,
                     ),
                   ),
                 ),
               ),
             ],
           ),
            const SizedBox(height: 16),

            // Payment
            SectionCard(
              children: [
                _sectionHeader(
                  context,
                  Icons.credit_card_rounded,
                  'Payment & AutoPay',
                ),
                const SizedBox(height: 14),
                _paymentRow(
                  context,
                  Icons.account_balance_rounded,
                  'HDFC Bank',
                  'Savings ••••4521',
                ),
                const SizedBox(height: 12),
                _paymentRow(
                  context,
                  Icons.phone_iphone_rounded,
                  'UPI',
                  'arjun@hdfc',
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: context.accent.withOpacity(0.5)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: Icon(
                      Icons.add_rounded,
                      color: context.accent,
                      size: 18,
                    ),
                    label: Text(
                      'Add payment method',
                      style: TextStyle(
                        color: context.accent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Notifications
            SectionCard(
              children: [
                _sectionHeader(
                  context,
                  Icons.notifications_rounded,
                  'Notifications',
                ),
                const SizedBox(height: 4),
                ToggleRow(
                  label: 'Renewal reminders',
                  value: _renewalReminders,
                  onChanged: (v) => setState(() => _renewalReminders = v),
                ),
                ToggleRow(
                  label: 'Claim updates',
                  value: _claimUpdates,
                  onChanged: (v) => setState(() => _claimUpdates = v),
                ),
                ToggleRow(
                  label: 'Learning nudges',
                  value: _learningNudges,
                  onChanged: (v) => setState(() => _learningNudges = v),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Preferences
            SectionCard(
              children: [
                _sectionHeader(
                  context,
                  Icons.settings_rounded,
                  'Preferences & Privacy',
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Language',
                      style: TextStyle(
                        color: context.textPrimary,
                        fontSize: 15,
                      ),
                    ),
                    Row(
                      children: [
                        _segment(
                          context,
                          'EN',
                          _language == 'EN',
                          () => setState(() => _language = 'EN'),
                        ),
                        _segment(
                          context,
                          'HI',
                          _language == 'HI',
                          () => setState(() => _language = 'HI'),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                ValueListenableBuilder<ThemeMode>(
                  valueListenable: ThemeController.mode,
                  builder: (context, currentMode, _) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Appearance',
                          style: TextStyle(
                            color: context.textPrimary,
                            fontSize: 15,
                          ),
                        ),
                        Row(
                          children: [
                            _iconSegment(
                              context,
                              Icons.smartphone_rounded,
                              currentMode == ThemeMode.system,
                              () => ThemeController.setMode(ThemeMode.system),
                            ),
                            _iconSegment(
                              context,
                              Icons.light_mode_rounded,
                              currentMode == ThemeMode.light,
                              () => ThemeController.setMode(ThemeMode.light),
                            ),
                            _iconSegment(
                              context,
                              Icons.dark_mode_rounded,
                              currentMode == ThemeMode.dark,
                              () => ThemeController.setMode(ThemeMode.dark),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 4),
                ToggleRow(
                  label: 'Biometric login',
                  value: _biometric,
                  onChanged: (v) => setState(() => _biometric = v),
                ),
                ToggleRow(
                  label: 'DigiLocker consent',
                  value: _digiLocker,
                  onChanged: (v) => setState(() => _digiLocker = v),
                ),
                ToggleRow(
                  label: 'Account aggregator consent',
                  value: _accountAggregator,
                  onChanged: (v) => setState(() => _accountAggregator = v),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Saved & bookmarked
            SectionCard(
              children: [
                _sectionHeader(
                  context,
                  Icons.bookmark_rounded,
                  'Saved & Bookmarked',
                ),
                const SizedBox(height: 12),
                _savedRow(
                  context,
                  'What is a Deductible? (Plain English)',
                  'Video',
                ),
                const SizedBox(height: 10),
                _savedRow(context, 'Understanding Waiting Periods', 'Video'),
              ],
            ),
            const SizedBox(height: 16),

            // OneInsure links
            SectionCard(
              children: [
                Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF7C7CF0), Color(0xFF5B6EF5)],
                        ),
                      ),
                      child: const Icon(
                        Icons.vpn_key_rounded,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'OneInsure',
                      style: TextStyle(
                        color: context.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                _linkRow(context, '❔', 'Who we are'),
                _linkRow(context, '📍', 'Find a branch'),
                _linkRow(context, '🎁', 'Refer a friend'),
                _linkRow(context, '💬', 'Support'),
              ],
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                'OneInsure v2.4.1 · IRDAI Registered Broker',
                style: TextStyle(color: context.textSecondary, fontSize: 11.5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pill(BuildContext context, IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _familyRow(
    BuildContext context,
    String name,
    String subtitle, {
    bool showArrow = true,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: context.bg,
            child: Icon(
              Icons.person_rounded,
              color: context.textSecondary,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: context.textPrimary,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: context.textSecondary,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
          if (showArrow)
            Icon(
              Icons.chevron_right_rounded,
              color: context.textSecondary,
              size: 20,
            ),
        ],
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, size: 18, color: context.accent),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            color: context.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _paymentRow(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: context.cardBorder,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: context.textPrimary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: context.textPrimary,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(color: context.textSecondary, fontSize: 12.5),
              ),
            ],
          ),
        ),
        StatusBadge(label: 'Active', color: const Color(0xFF34C989)),
      ],
    );
  }

  Widget _segment(
    BuildContext context,
    String label,
    bool selected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? context.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected
                ? (context.isDark ? Colors.black87 : Colors.white)
                : context.textSecondary,
            fontWeight: FontWeight.w700,
            fontSize: 12.5,
          ),
        ),
      ),
    );
  }

  Widget _iconSegment(
    BuildContext context,
    IconData icon,
    bool selected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(left: 4),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: selected ? context.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 16,
          color: selected
              ? (context.isDark ? Colors.black87 : Colors.white)
              : context.textSecondary,
        ),
      ),
    );
  }

  Widget _savedRow(BuildContext context, String title, String type) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: context.bg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            Icons.play_circle_fill_rounded,
            size: 18,
            color: context.textSecondary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: context.textPrimary,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                type,
                style: TextStyle(color: context.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ),
        Icon(
          Icons.chevron_right_rounded,
          color: context.textSecondary,
          size: 20,
        ),
      ],
    );
  }

  Widget _linkRow(BuildContext context, String emoji, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: context.textPrimary, fontSize: 14.5),
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: context.textSecondary,
            size: 20,
          ),
        ],
      ),
    );
  }
}
