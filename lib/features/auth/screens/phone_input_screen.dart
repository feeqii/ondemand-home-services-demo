import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/tokens.dart';
import '../../../core/ui/components/app_button.dart';
import '../../../core/ui/components/app_text_field.dart';
import '../../../core/ui/layout/app_scaffold.dart';
import '../state/auth_controller.dart';

class PhoneInputScreen extends ConsumerStatefulWidget {
  const PhoneInputScreen({super.key});

  @override
  ConsumerState<PhoneInputScreen> createState() => _PhoneInputScreenState();
}

class _PhoneInputScreenState extends ConsumerState<PhoneInputScreen> {
  final TextEditingController _controller = TextEditingController(text: '+1 ');

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(title: const Text('Welcome back')),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Book trusted home services in minutes.',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              'Enter your phone to continue. OTP is mocked for demo speed.',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 24),
            AppTextField(
              label: 'Phone Number',
              controller: _controller,
              keyboardType: TextInputType.phone,
              hintText: '+1 555 000 1234',
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: 'Continue',
              key: const ValueKey('auth-phone-continue'),
              onPressed: () {
                ref
                    .read(authControllerProvider.notifier)
                    .setPhone(_controller.text.trim());
                context.push('/auth/otp');
              },
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppRadii.medium),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lock_outline, color: AppColors.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Demo mode uses a fake OTP so you can explore all roles quickly.',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: AppColors.muted),
                    ),
                  ),
                ],
              ),
            ),
          ].animate(interval: 80.ms).fadeIn().slideY(begin: 0.1),
        ),
      ),
    );
  }
}
