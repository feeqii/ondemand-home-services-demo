import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/tokens.dart';
import '../../../core/ui/components/surface_card.dart';
import '../../../models/enums.dart';
import '../state/admin_providers.dart';
import '../widgets/demo_controls.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final providersAsync = ref.watch(adminProvidersProvider);
    final bookingsAsync = ref.watch(adminBookingsProvider);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Text(
          'Today at a glance',
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: SurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Bookings'),
                    const SizedBox(height: 6),
                    bookingsAsync.when(
                      data: (bookings) => Text(
                        '${bookings.length}',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      loading: () => const Text('—'),
                      error: (_, __) => const Text('—'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Pending approvals'),
                    const SizedBox(height: 6),
                    providersAsync.when(
                      data: (providers) => Text(
                        '${providers.where((p) => !p.isApproved).length}',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      loading: () => const Text('—'),
                      error: (_, __) => const Text('—'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        bookingsAsync.when(
          data: (bookings) {
            final active = bookings
                .where((b) => b.status == BookingStatus.inProgress)
                .length;
            return SurfaceCard(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Active jobs'),
                  Text(
                    '$active',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            );
          },
          loading: () => const SizedBox.shrink(),
          error: (_, __) => const SizedBox.shrink(),
        ),
        const SizedBox(height: 20),
        const DemoControls(),
      ],
    );
  }
}
