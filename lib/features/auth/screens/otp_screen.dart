import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/tokens.dart';
import '../../../core/ui/components/app_button.dart';
import '../../../core/ui/components/app_text_field.dart';
import '../../../core/ui/layout/app_scaffold.dart';
import '../state/auth_controller.dart';

class OtpScreen extends ConsumerStatefulWidget {
  const OtpScreen({super.key});

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  final TextEditingController _otpController =
      TextEditingController(text: '123456');

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(title: const Text('Verify OTP')),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Enter the 6-digit code',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              'Use 123456 or tap continue to skip.',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 24),
            AppTextField(
              label: 'OTP',
              controller: _otpController,
              keyboardType: TextInputType.number,
              hintText: '123456',
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: 'Continue',
              key: const ValueKey('auth-otp-continue'),
              onPressed: () async {
                await ref.read(authControllerProvider.notifier).verifyOtp();
                if (!context.mounted) return;
                context.go('/auth/role');
              },
                ),
            const SizedBox(height: 16),
            SecondaryButton(
              label: 'Resend code',
              onPressed: () {},
            ),
          ].animate(interval: 80.ms).fadeIn().slideY(begin: 0.1),
        ),
      ),
    );
  }
}
