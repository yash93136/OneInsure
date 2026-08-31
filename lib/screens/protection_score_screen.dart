import 'package:flutter/material.dart';
import 'package:oneinsure/screens/auth/almost_there_screen.dart';
import 'package:oneinsure/screens/main_screens/home_screen.dart';
import 'package:oneinsure/widgets/custom_appbar.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';


class ProtectionScoreScreen extends StatefulWidget {
  const ProtectionScoreScreen({super.key});

  @override
  State<ProtectionScoreScreen> createState() => _ProtectionScoreScreenState();
}

class _ProtectionScoreScreenState extends State<ProtectionScoreScreen> {
  final TextEditingController _nameController =
      TextEditingController(text: 'Ananya Sharma');
  final TextEditingController _dobController = TextEditingController();

  final Set<String> _dependents = {'Spouse / partner'};
  final Set<String> _policies = {'Health Insurance'};

  final List<String> _dependentOptions = [
    'Spouse / partner',
    'Children',
    'Parents above 60',
  ];

  final List<String> _policyOptions = [
    'Health Insurance',
    'Term Life  Insurance',
    'Car Insurance',
    'Two-wheeler Insurance',
    'Travel Insurance',
    'Home Insurance',
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
          child: Column(
            children: [
               CustomAppBar.simple(text: ',', context: context),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  'OI Protection Score',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: context.textPrimary,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Let us set up your OI protection Score with quick answers',
                textAlign: TextAlign.center,
                style: TextStyle(color: context.textSecondary, fontSize: 14.5),
              ),
              const SizedBox(height: 24),

              SectionCard(children: [
                Text('About you',
                    style: TextStyle(
                        color: context.textPrimary,
                        fontSize: 17,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 18),
                Text('Full Name',
                    style: TextStyle(color: context.textSecondary, fontSize: 13.5)),
                const SizedBox(height: 8),
                AppTextField(controller: _nameController, hint: 'Your name'),
                const SizedBox(height: 18),
                Text('Date of Birth',
                    style: TextStyle(color: context.textSecondary, fontSize: 13.5)),
                const SizedBox(height: 8),
                AppTextField(
                  controller: _dobController,
                  hint: 'Help us judge life-stage needs',
                  readOnly: true,
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime(1995, 1, 1),
                      firstDate: DateTime(1940),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) {
                      _dobController.text = '${picked.day}/${picked.month}/${picked.year}';
                      setState(() {});
                    }
                  },
                ),
              ]),
              const SizedBox(height: 18),

              SectionCard(children: [
                Text('Who depends on you?',
                    style: TextStyle(
                        color: context.textPrimary,
                        fontSize: 17,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _dependentOptions.map((o) {
                    final sel = _dependents.contains(o);
                    return GestureDetector(
                      onTap: () => setState(() =>
                          sel ? _dependents.remove(o) : _dependents.add(o)),
                      child: Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                        decoration: BoxDecoration(
                          color: sel ? context.accent : context.bg,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                              color: sel ? context.accent : context.cardBorder),
                        ),
                        child: Text(o,
                            style: TextStyle(
                              color: sel
                                  ? (context.isDark ? Colors.black87 : Colors.white)
                                  : context.textSecondary,
                              fontWeight: FontWeight.w600,
                              fontSize: 13.5,
                            )),
                      ),
                    );
                  }).toList(),
                ),
              ]),
              const SizedBox(height: 18),

              SectionCard(
                highlightBorder: true,
                children: [
                  Text('What policies do you already have?',
                      style: TextStyle(
                          color: context.textPrimary,
                          fontSize: 17,
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: 16),
                  ..._policyOptions.map((p) {
                    final sel = _policies.contains(p);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: GestureDetector(
                        onTap: () => setState(
                            () => sel ? _policies.remove(p) : _policies.add(p)),
                        child: Container(
                          width: double.infinity,
                          padding:
                              const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                          decoration: BoxDecoration(
                            color: context.bg,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                                color: sel ? context.accent : context.cardBorder,
                                width: sel ? 1.6 : 1),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(p,
                                  style: TextStyle(
                                      color: context.textPrimary,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600)),
                              Icon(
                                sel
                                    ? Icons.radio_button_checked_rounded
                                    : Icons.radio_button_off_rounded,
                                color: sel
                                    ? const Color(0xFF3AA0FF)
                                    : context.textSecondary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
              const SizedBox(height: 20),
              PrimaryButton(
                label: 'Calculate my OI Protection Score',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AlmostThereScreen()),
                  );
                },

              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: OutlinedButton(
                     onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                  );
                },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: context.cardBorder),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text('Skip for now',
                      style: TextStyle(
                          color: context.textSecondary, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
