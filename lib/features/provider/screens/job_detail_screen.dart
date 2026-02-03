import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../app/theme/tokens.dart';
import '../../../core/ui/components/app_button.dart';
import '../../../core/ui/components/status_chip.dart';
import '../../../core/ui/components/surface_card.dart';
import '../../../core/utils/format_utils.dart';
import '../../../models/enums.dart';
import '../state/provider_providers.dart';

class JobDetailScreen extends ConsumerWidget {
  const JobDetailScreen({super.key, required this.bookingId});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jobsAsync = ref.watch(providerJobsProvider);
    final provider = ref.watch(currentProviderUserProvider);
    final backend = ref.read(demoBackendProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Job detail')),
      body: jobsAsync.when(
        data: (jobs) {
          final jobIndex = jobs.indexWhere((b) => b.id == bookingId);
          if (jobIndex == -1) {
            return const Center(child: Text('Job not found'));
          }
          final job = jobs[jobIndex];
          final service = backend.serviceById(job.serviceId);
          final address = backend.addressById(job.addressId);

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
                          '${formatDate(job.scheduledDate)} • ${job.timeSlotLabel}',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: AppColors.muted),
                        ),
                        StatusChip(status: job.status),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(address.line1),
                    const SizedBox(height: 6),
                    Text(
                      job.notes ?? 'No special notes',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: AppColors.muted),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              if (job.status == BookingStatus.pending)
                PrimaryButton(
                  label: 'Accept job',
                  onPressed: provider == null
                      ? null
                      : () async {
                          await ref
                              .read(providerRepositoryProvider)
                              .acceptBooking(provider.id, job.id);
                        },
                ),
              if (job.status == BookingStatus.accepted)
                PrimaryButton(
                  label: 'Start job',
                  onPressed: provider == null
                      ? null
                      : () async {
                          await ref
                              .read(providerRepositoryProvider)
                              .updateStatus(
                                providerId: provider.id,
                                bookingId: job.id,
                                status: BookingStatus.inProgress,
                              );
                        },
                ),
              if (job.status == BookingStatus.inProgress)
                PrimaryButton(
                  label: 'Mark complete',
                  onPressed: provider == null
                      ? null
                      : () async {
                          await ref
                              .read(providerRepositoryProvider)
                              .updateStatus(
                                providerId: provider.id,
                                bookingId: job.id,
                                status: BookingStatus.completed,
                              );
                        },
                ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const Center(child: Text('Job not found')),
      ),
    );
  }
}
