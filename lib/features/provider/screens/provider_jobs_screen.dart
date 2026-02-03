import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/tokens.dart';
import '../../../core/ui/components/empty_state.dart';
import '../../../core/ui/components/surface_card.dart';
import '../../../core/utils/format_utils.dart';
import '../../../models/enums.dart';
import '../state/provider_providers.dart';
import '../../../app/app_providers.dart';

class ProviderJobsScreen extends ConsumerWidget {
  const ProviderJobsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jobsAsync = ref.watch(providerJobsProvider);
    final providerUser = ref.watch(currentProviderUserProvider);

    return jobsAsync.when(
      data: (jobs) {
        if (jobs.isEmpty) {
          return const EmptyState(
            title: 'No jobs yet',
            message: 'Go online to start receiving requests.',
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.all(AppSpacing.lg),
          itemCount: jobs.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final job = jobs[index];
            return SurfaceCard(
              onTap: () => context.push('/provider/job/${job.id}'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Job #${job.id.substring(job.id.length - 4)}',
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        bookingStatusLabel(job.status),
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(color: AppColors.muted),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${formatDate(job.scheduledDate)} • ${job.timeSlotLabel}',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.muted),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      if (job.status == BookingStatus.pending)
                        Expanded(
                          child: FilledButton(
                            onPressed: providerUser == null
                                ? null
                                : () async {
                                    await ref
                                        .read(providerRepositoryProvider)
                                        .acceptBooking(providerUser.id, job.id);
                                  },
                            child: const Text('Accept'),
                          ),
                        ),
                      if (job.status == BookingStatus.accepted)
                        Expanded(
                          child: FilledButton(
                            onPressed: providerUser == null
                                ? null
                                : () async {
                                    await ref
                                        .read(providerRepositoryProvider)
                                        .updateStatus(
                                          providerId: providerUser.id,
                                          bookingId: job.id,
                                          status: BookingStatus.inProgress,
                                        );
                                  },
                            child: const Text('Start'),
                          ),
                        ),
                      if (job.status == BookingStatus.inProgress)
                        Expanded(
                          child: FilledButton(
                            onPressed: providerUser == null
                                ? null
                                : () async {
                                    await ref
                                        .read(providerRepositoryProvider)
                                        .updateStatus(
                                          providerId: providerUser.id,
                                          bookingId: job.id,
                                          status: BookingStatus.completed,
                                        );
                                  },
                            child: const Text('Complete'),
                          ),
                        ),
                      if (job.status == BookingStatus.completed)
                        const Text('Completed'),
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
        title: 'Unable to load jobs',
        message: 'Please check your connection.',
      ),
    );
  }
}
