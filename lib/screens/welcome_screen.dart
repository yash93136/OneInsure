import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import '../widgets/common_widgets.dart';
import 'otp_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const OneInsureLogo(),
                  // Quick theme toggle for dev/testing — real toggle lives on
                  // the Profile screen's "Appearance" control.
                  IconButton(
                    onPressed: ThemeController.toggle,
                    icon: Icon(
                      context.isDark
                          ? Icons.light_mode_rounded
                          : Icons.dark_mode_rounded,
                      color: context.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              const StepProgressBar(currentStep: 1),
              const SizedBox(height: 28),
              Text('Welcome to OneInsure',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 6),
              const Text('👋', style: TextStyle(fontSize: 26)),
              const SizedBox(height: 12),
              Text(
                'Enter your mobile number to continue securely.',
                style: TextStyle(color: context.textSecondary, fontSize: 15.5),
              ),
              const SizedBox(height: 24),
              AppTextField(
                controller: _phoneController,
                hint: 'Mobile number',
                keyboardType: TextInputType.phone,
                prefix: Text(
                  '+91',
                  style: TextStyle(
                    color: context.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              InfoBanner(
                emoji: '🔒',
                text:
                    "We'll send an OTP to verify your number. Your data is encrypted and never shared.",
              ),
              const Spacer(),
              PrimaryButton(
                label: 'Get OTP',
                icon: Icons.arrow_forward_rounded,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => OtpScreen(
                        phoneNumber: _phoneController.text.isEmpty
                            ? '1234567890'
                            : _phoneController.text,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
