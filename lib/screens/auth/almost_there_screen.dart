import 'package:flutter/material.dart';
import 'package:oneinsure/screens/main_shell.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

/// Onboarding step: collect Full Name + Date of Birth.
/// Matches the "Almost there" screen — works in both dark & light themes
/// via the shared ThemeController-driven ThemeData.
class AlmostThereScreen extends StatefulWidget {
  final VoidCallback? onGetStarted;
  final VoidCallback? onSkip;

  const AlmostThereScreen({super.key, this.onGetStarted, this.onSkip});

  @override
  State<AlmostThereScreen> createState() => _AlmostThereScreenState();
}

class _AlmostThereScreenState extends State<AlmostThereScreen> {
  final TextEditingController _nameController = TextEditingController(
    text: 'Arjun Sharma',
  );
  final TextEditingController _dobController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  Future<void> _pickDob() async {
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const OneInsureLogo(),
              const SizedBox(height: 28),
              const StepProgressBar(currentStep: 3),
              const SizedBox(height: 28),
              Text(
                'Almost there',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              Text(
                'Tell us your name and date of birth to set up your account.',
                style: TextStyle(
                  color: context.textSecondary,
                  fontSize: 15.5,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 28),

              Text(
                'Full Name',
                style: TextStyle(
                  color: context.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              AppTextField(controller: _nameController, hint: 'Your name'),
              const SizedBox(height: 22),

              Text(
                'Date of Birth',
                style: TextStyle(
                  color: context.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              AppTextField(
                controller: _dobController,
                hint: 'Help us judge life-stage needs',
                readOnly: true,
                onTap: _pickDob,
              ),
              const SizedBox(height: 16),

              InfoBanner(
                emoji: '✨',
                text:
                    'This helps us personalise your OI Protection Score and recommend the right covers.',
              ),
              const Spacer(),

              PrimaryButton(
                label: 'Get Started 🛡️',
                onPressed: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (_) => const MainShell()));
                },
              ),
              const SizedBox(height: 16),
              Center(
                child: GestureDetector(
                  onTap:
                      widget.onSkip ??
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const MainShell()),
                        );
                      },
                  child: Text(
                    'Skip for now',
                    style: TextStyle(
                      color: context.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
