import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../app/theme/tokens.dart';
import '../../../core/ui/components/app_button.dart';
import '../../../models/enums.dart';
import '../state/admin_providers.dart';

class DemoControls extends ConsumerWidget {
  const DemoControls({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final providersAsync = ref.watch(adminProvidersProvider);
    final bookingsAsync = ref.watch(adminBookingsProvider);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadii.medium),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Demo controls',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          providersAsync.when(
            data: (providers) {
              final provider = providers.isNotEmpty ? providers.first : null;
              return PrimaryButton(
                label: provider != null && provider.isApproved
                    ? 'Provider already approved'
                    : 'Approve provider',
                onPressed: provider != null && !provider.isApproved
                    ? () async {
                        await ref
                            .read(adminRepositoryProvider)
                            .approveProvider(provider.id);
                      }
                    : null,
              );
            },
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: 'Create sample booking',
            onPressed: () async {
              await ref.read(adminRepositoryProvider).createSampleBooking();
              ref.invalidate(adminBookingsProvider);
            },
          ),
          const SizedBox(height: 12),
          bookingsAsync.when(
            data: (bookings) {
              if (bookings.isEmpty) return const SizedBox.shrink();
              final booking = bookings.first;
              return SecondaryButton(
                label: 'Force status → Completed',
                onPressed: () async {
                  await ref
                      .read(adminRepositoryProvider)
                      .forceStatus(booking.id, BookingStatus.completed);
                  ref.invalidate(adminBookingsProvider);
                },
              );
            },
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          const SizedBox(height: 8),
          Text(
            'Use these to drive the live demo in seconds.',
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}
