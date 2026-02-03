import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/tokens.dart';
import '../../../core/ui/components/empty_state.dart';
import '../../../core/ui/components/surface_card.dart';
import '../state/booking_draft_controller.dart';
import '../state/customer_providers.dart';

class AddressPickerScreen extends ConsumerWidget {
  const AddressPickerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final addressesAsync = ref.watch(customerAddressesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose address'),
        actions: [
          IconButton(
            onPressed: () => context.push('/customer/address/new'),
            icon: const Icon(Icons.add_location_alt),
          ),
        ],
      ),
      body: addressesAsync.when(
        data: (addresses) {
          if (addresses.isEmpty) {
            return EmptyState(
              title: 'No saved addresses',
              message: 'Add an address to continue booking.',
              actionLabel: 'Add address',
              onAction: () => context.push('/customer/address/new'),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.lg),
            itemCount: addresses.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final address = addresses[index];
              return SurfaceCard(
                onTap: () {
                  ref
                      .read(bookingDraftProvider.notifier)
                      .setAddress(address.id);
                  context.push('/customer/review');
                },
                child: Row(
                  children: [
                    const Icon(Icons.location_on, color: AppColors.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            address.label,
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${address.line1}, ${address.city}',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: AppColors.muted),
                          ),
                        ],
                      ),
                    ),
                    if (address.isDefault)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text('Default'),
                      ),
                  ],
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const Center(child: Text('Unable to load addresses')),
      ),
    );
  }
}
