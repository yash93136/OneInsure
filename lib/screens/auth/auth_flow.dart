import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oneinsure/screens/main_shell.dart';
import '../../theme/app_theme.dart';
import '../../theme/theme_controller.dart';
import '../../widgets/common_widgets.dart';

class AuthFlow extends StatefulWidget {
  const AuthFlow({super.key});

  @override
  State<AuthFlow> createState() => _AuthFlowState();
}

class _AuthFlowState extends State<AuthFlow> {
  int _step = 1; // 1 = phone, 2 = otp, 3 = almost there

  // Step 1
  final _phoneController = TextEditingController();
  String? _phoneError;

  // Step 2
  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _otpFocusNodes = List.generate(6, (_) => FocusNode());
  bool get _otpComplete => _otpControllers.every((c) => c.text.isNotEmpty);

  // Step 3
  final _nameController = TextEditingController();
  final _dobController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    for (final c in _otpControllers) c.dispose();
    for (final f in _otpFocusNodes) f.dispose();
    _nameController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  void _nextStep(int step) => setState(() => _step = step);

  Future<void> _pickDob() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1995, 1, 1),
      firstDate: DateTime(1940),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(
        () => _dobController.text =
            '${picked.day}/${picked.month}/${picked.year}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ──────────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [const OneInsureLogo()],
              ),
              const SizedBox(height: 28),

              // ── Animated progress bar (single widget, step changes) ──
              StepProgressBar(currentStep: _step),
              const SizedBox(height: 28),

              // ── Step content ─────────────────────────────────────
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: KeyedSubtree(
                    key: ValueKey(_step),
                    child: _buildStep(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 1:
        return _StepPhone(
          controller: _phoneController,
          error: _phoneError,
          onChanged: () => setState(() {}),
          onNext: (phone) {
            final p = phone.trim();
            if (p.length != 10 || !RegExp(r'^[0-9]+$').hasMatch(p)) {
              setState(
                () =>
                    _phoneError = 'Please enter a valid 10-digit mobile number',
              );
              return;
            }
            setState(() => _phoneError = null);
            _nextStep(2);
          },
        );
      case 2:
        return _StepOtp(
          phoneNumber: _phoneController.text.trim(),
          controllers: _otpControllers,
          focusNodes: _otpFocusNodes,
          isComplete: _otpComplete,
          onChanged: () => setState(() {}),
          onNext: () => _nextStep(3),
        );
      case 3:
      default:
        return _StepAlmostThere(
          nameController: _nameController,
          dobController: _dobController,
          onPickDob: _pickDob,
          onDone: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const MainShell()),
          ),
        );
    }
  }
}

// ── Step 1: Phone ────────────────────────────────────────────────────────────
class _StepPhone extends StatelessWidget {
  final TextEditingController controller;
  final String? error;
  final void Function(String) onNext;
   final VoidCallback onChanged; 

  const _StepPhone({
    required this.controller,
    required this.error,
    required this.onNext,
    required this.onChanged,
  });

  bool get _isComplete {
    final phone = controller.text.trim();

    return phone.length == 10 && RegExp(r'^[0-9]{10}$').hasMatch(phone);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome to OneInsure',
          style: Theme.of(context).textTheme.headlineMedium,
        ),

        const SizedBox(height: 6),

        const Text('👋', style: TextStyle(fontSize: 26)),

        const SizedBox(height: 12),

        Text(
          'Enter your mobile number to continue securely.',
          style: TextStyle(color: context.textSecondary, fontSize: 15.5),
        ),

        const SizedBox(height: 24),

        AppTextField(
          controller: controller,
          hint: 'Mobile number',
          keyboardType: TextInputType.phone,
          maxLength: 10,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
           onChanged: (_) => onChanged(),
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

        if (error != null) ...[
          const SizedBox(height: 10),
          Text(
            error!,
            style: TextStyle(color: Colors.red.shade400, fontSize: 13),
          ),
        ],

        const Spacer(),

        PrimaryButton(
          label: 'Verify & Continue',
          icon: Icons.arrow_forward_rounded,
          onPressed: _isComplete
              ? () {
                  onNext(controller.text.trim());
                }
              : null,
        ),
      ],
    );
  }
}
// ── Step 2: OTP ──────────────────────────────────────────────────────────────

class _StepOtp extends StatelessWidget {
  final String phoneNumber;
  final List<TextEditingController> controllers;
  final List<FocusNode> focusNodes;
  final bool isComplete;
  final VoidCallback onChanged;
  final VoidCallback onNext;

  const _StepOtp({
    required this.phoneNumber,
    required this.controllers,
    required this.focusNodes,
    required this.isComplete,
    required this.onChanged,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Verify your number',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 10),
        Text(
          'We sent a 6-digit OTP to +91 $phoneNumber',
          style: TextStyle(color: context.textSecondary, fontSize: 15),
        ),
        const SizedBox(height: 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(6, (i) => _otpBox(context, i)),
        ),
        const SizedBox(height: 20),
        Center(
          child: RichText(
            text: TextSpan(
              style: TextStyle(color: context.textSecondary, fontSize: 14),
              children: [
                const TextSpan(text: "Didn't receive it? "),
                TextSpan(
                  text: 'Resend OTP',
                  style: TextStyle(
                    color: context.accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),

        const Spacer(),
        PrimaryButton(
          label: 'Verify & Continue',
          icon: Icons.arrow_forward_rounded,
          onPressed: isComplete ? onNext : null,
        ),
      ],
    );
  }

  Widget _otpBox(BuildContext context, int i) {
    return SizedBox(
      width: 48,
      height: 58,
      child: TextField(
        controller: controllers[i],
        focusNode: focusNodes[i],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: TextStyle(
          color: context.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: context.card,
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: context.accent.withOpacity(0.6)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: context.accent, width: 2),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty && i < 5) focusNodes[i + 1].requestFocus();
          if (value.isEmpty && i > 0) focusNodes[i - 1].requestFocus();
          onChanged();
        },
      ),
    );
  }
}

// ── Step 3: Almost There ─────────────────────────────────────────────────────

class _StepAlmostThere extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController dobController;
  final VoidCallback onPickDob;
  final VoidCallback onDone;

  const _StepAlmostThere({
    required this.nameController,
    required this.dobController,
    required this.onPickDob,
    required this.onDone,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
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
                  AppTextField(controller: nameController, hint: 'Your name'),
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
                    controller: dobController,
                    hint: 'DD/MM/YYYY',
                    readOnly: true,
                    onTap: onPickDob,
                  ),
                  const SizedBox(height: 16),
                  InfoBanner(
                    emoji: '✨',
                    text:
                        'This helps us personalise your OI Protection Score and recommend the right covers.',
                  ),
                  const Spacer(),
                  PrimaryButton(label: 'Get Started 🛡️', onPressed: onDone),
                  const SizedBox(height: 16),
                  Center(
                    child: GestureDetector(
                      onTap: onDone,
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
      },
    );
  }
}