import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/app_providers.dart';
import '../../../app/theme/tokens.dart';
import '../../../core/ui/components/app_button.dart';
import '../../../core/ui/components/status_chip.dart';
import '../../../core/ui/components/surface_card.dart';
import '../../../core/utils/format_utils.dart';
import '../../../models/enums.dart';
import '../state/customer_providers.dart';

class BookingDetailScreen extends ConsumerWidget {
  const BookingDetailScreen({super.key, required this.bookingId});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookingsAsync = ref.watch(customerBookingsProvider);
    final bookingRepo = ref.read(bookingRepositoryProvider);
    final backend = ref.read(demoBackendProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Booking details')),
      body: bookingsAsync.when(
        data: (bookings) {
          final bookingIndex = bookings.indexWhere((b) => b.id == bookingId);
          if (bookingIndex == -1) {
            return const Center(child: Text('Booking not found'));
          }
          final booking = bookings[bookingIndex];
          final service = backend.serviceById(booking.serviceId);
          final address = backend.addressById(booking.addressId);
          final events = bookingRepo.bookingEventsFor(booking.id);

          return ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              SurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.name,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${formatDate(booking.scheduledDate)} • ${booking.timeSlotLabel}',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: AppColors.muted),
                        ),
                        StatusChip(status: booking.status),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      address.line1,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(color: AppColors.muted),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              if (booking.providerId != null)
                FutureBuilder(
                  future: backend.getProviderProfile(booking.providerId!),
                  builder: (context, snapshot) {
                    final profile = snapshot.data;
                    if (profile == null) return const SizedBox.shrink();
                    return SurfaceCard(
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 24,
                            backgroundColor: AppColors.primary,
                            child: Icon(Icons.person, color: Colors.white),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Ravi Mehta',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${profile.avgRating.toStringAsFixed(1)} rating • ${profile.totalJobs} jobs',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(color: AppColors.muted),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.call, color: AppColors.primary),
                        ],
                      ),
                    );
                  },
                ),
              const SizedBox(height: 16),
              SurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Status timeline',
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 12),
                    ...events.map((event) => _TimelineRow(
                          title: bookingStatusLabel(event.toStatus),
                          time: formatDateTime(event.createdAt),
                        )),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              if (booking.status == BookingStatus.completed)
                PrimaryButton(
                  label: 'Rate your provider',
                  onPressed: () {
                    context.push('/customer/rating/${booking.id}');
                  },
                ),
              const SizedBox(height: 12),
              SecondaryButton(
                label: 'Back to Home',
                onPressed: () => context.go('/customer'),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const Center(child: Text('Booking not found')),
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.title, required this.time});

  final String title;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 10,
            width: 10,
            margin: const EdgeInsets.only(top: 6),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  time,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
