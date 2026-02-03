import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/tokens.dart';
import '../../../core/ui/components/empty_state.dart';
import '../../../core/ui/components/skeleton_list.dart';
import '../../../core/ui/components/status_chip.dart';
import '../../../core/ui/components/surface_card.dart';
import '../../../core/utils/format_utils.dart';
import '../../../models/booking.dart';
import '../../../models/enums.dart';
import '../state/customer_providers.dart';

class CustomerBookingsScreen extends ConsumerWidget {
  const CustomerBookingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookingsAsync = ref.watch(customerBookingsProvider);

    return bookingsAsync.when(
      data: (bookings) {
        if (bookings.isEmpty) {
          return const EmptyState(
            title: 'No bookings yet',
            message: 'Browse services and book your first appointment.',
          );
        }
        final active = bookings
            .where((b) =>
                b.status == BookingStatus.pending ||
                b.status == BookingStatus.accepted ||
                b.status == BookingStatus.inProgress)
            .toList();
        final past = bookings
            .where((b) =>
                b.status == BookingStatus.completed ||
                b.status == BookingStatus.cancelled ||
                b.status == BookingStatus.rejected)
            .toList();
        return ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            _Section(title: 'Active', bookings: active),
            const SizedBox(height: 20),
            _Section(title: 'Past', bookings: past),
          ],
        );
      },
      loading: () => const SkeletonList(itemCount: 5),
      error: (_, __) => const EmptyState(
        title: 'Something went wrong',
        message: 'We could not load your bookings. Try again.',
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.bookings});

  final String title;
  final List<Booking> bookings;

  @override
  Widget build(BuildContext context) {
    if (bookings.isEmpty) {
      return Text(
        '$title (0)',
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.w700),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$title (${bookings.length})',
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        ...bookings.map((booking) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SurfaceCard(
                onTap: () =>
                    context.push('/customer/booking/${booking.id}'),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppRadii.small),
                      ),
                      child: const Icon(Icons.home_repair_service,
                          color: AppColors.primary),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Booking #${booking.id.substring(booking.id.length - 4)}',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${formatDate(booking.scheduledDate)} • ${booking.timeSlotLabel}',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: AppColors.muted),
                          ),
                        ],
                      ),
                    ),
                    StatusChip(status: booking.status),
                  ],
                ),
              ),
            )),
      ],
    );
  }
}
