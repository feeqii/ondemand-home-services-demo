import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../app/theme/tokens.dart';
import '../../../core/ui/components/empty_state.dart';
import '../../../core/ui/components/status_chip.dart';
import '../../../core/ui/components/surface_card.dart';
import '../../../core/utils/format_utils.dart';
import '../../../models/enums.dart';
import '../state/admin_providers.dart';

class AdminBookingsScreen extends ConsumerStatefulWidget {
  const AdminBookingsScreen({super.key});

  @override
  ConsumerState<AdminBookingsScreen> createState() => _AdminBookingsScreenState();
}

class _AdminBookingsScreenState extends ConsumerState<AdminBookingsScreen> {
  BookingStatus? _filter;

  @override
  Widget build(BuildContext context) {
    final bookingsAsync = ref.watch(adminBookingsProvider);

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              FilterChip(
                label: const Text('All'),
                selected: _filter == null,
                onSelected: (_) => setState(() => _filter = null),
              ),
              const SizedBox(width: 8),
              ...BookingStatus.values.map((status) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(bookingStatusLabel(status)),
                      selected: _filter == status,
                      onSelected: (_) => setState(() => _filter = status),
                    ),
                  )),
            ],
          ),
        ),
        Expanded(
          child: bookingsAsync.when(
            data: (bookings) {
              final filtered = _filter == null
                  ? bookings
                  : bookings.where((b) => b.status == _filter).toList();
              if (filtered.isEmpty) {
                return const EmptyState(
                  title: 'No bookings',
                  message: 'Bookings will appear here as customers place orders.',
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final booking = filtered[index];
                  return SurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Booking #${booking.id.substring(booking.id.length - 4)}',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            StatusChip(status: booking.status),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${formatDate(booking.scheduledDate)} • ${booking.timeSlotLabel}',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: AppColors.muted),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Text(
                              'Estimate: ${formatCurrency(booking.priceEstimate ?? 0)}',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.muted),
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: () async {
                                await ref
                                    .read(adminRepositoryProvider)
                                    .forceStatus(
                                        booking.id, BookingStatus.completed);
                                ref.invalidate(adminBookingsProvider);
                              },
                              child: const Text('Force complete'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) => const EmptyState(
              title: 'Unable to load bookings',
              message: 'Please try again later.',
            ),
          ),
        ),
      ],
    );
  }
}
