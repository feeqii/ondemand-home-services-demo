import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/app_providers.dart';
import '../../../app/theme/tokens.dart';
import '../../../core/ui/components/app_button.dart';
import '../../../core/ui/components/app_text_field.dart';
import '../../../core/ui/components/surface_card.dart';
import '../../../core/utils/format_utils.dart';
import '../../../models/address.dart';
import '../../../models/service.dart';
import '../state/booking_draft_controller.dart';
import '../state/customer_providers.dart';

class BookingReviewScreen extends ConsumerStatefulWidget {
  const BookingReviewScreen({super.key});

  @override
  ConsumerState<BookingReviewScreen> createState() => _BookingReviewScreenState();
}

class _BookingReviewScreenState extends ConsumerState<BookingReviewScreen> {
  bool _loading = false;
  final TextEditingController _notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(bookingDraftProvider);
    final user = ref.watch(currentUserProvider);
    if (draft == null || user == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Review booking')),
        body: const Center(child: Text('No booking in progress.')),
      );
    }

    final backend = ref.read(demoBackendProvider);
    final Service service = backend.serviceById(draft.serviceId);
    if (draft.addressId == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Review & confirm')),
        body: const Center(child: Text('Select an address to continue.')),
      );
    }
    final Address address = backend.addressById(draft.addressId!);

    final dateOptions = List.generate(3, (i) => DateTime.now().add(Duration(days: i + 1)));
    final timeSlots = const [
      '9:00 AM - 11:00 AM',
      '1:00 PM - 2:30 PM',
      '4:00 PM - 6:00 PM',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Review & confirm')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.xl),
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
                Text(service.description),
                const SizedBox(height: 8),
                Text(
                  'Estimated ${formatCurrency(service.basePrice)}',
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: AppColors.primary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Address',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Text('${address.line1}, ${address.city}'),
                const SizedBox(height: 4),
                Text(address.label, style: const TextStyle(color: AppColors.muted)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Select date',
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: dateOptions
                .map((date) => ChoiceChip(
                      label: Text(formatDate(date)),
                      selected: draft.scheduledDate?.day == date.day &&
                          draft.scheduledDate?.month == date.month,
                      onSelected: (_) {
                        ref
                            .read(bookingDraftProvider.notifier)
                            .setSchedule(date, draft.timeSlotLabel ?? timeSlots.first);
                      },
                    ))
                .toList(),
          ),
          const SizedBox(height: 16),
          Text(
            'Select time slot',
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: timeSlots
                .map((slot) => ChoiceChip(
                      label: Text(slot),
                      selected: draft.timeSlotLabel == slot,
                      onSelected: (_) {
                        ref
                            .read(bookingDraftProvider.notifier)
                            .setSchedule(draft.scheduledDate ?? dateOptions.first, slot);
                      },
                    ))
                .toList(),
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: 'Notes for provider (optional)',
            controller: _notesController,
            maxLines: 3,
            hintText: 'Gate code, special instructions, etc.',
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: _loading ? 'Booking...' : 'Confirm booking',
            isLoading: _loading,
            key: const ValueKey('confirm-booking'),
            onPressed: () async {
              setState(() => _loading = true);
              ref
                  .read(bookingDraftProvider.notifier)
                  .setNotes(_notesController.text.trim());
              final draftState = ref.read(bookingDraftProvider);
              if (draftState == null || draftState.addressId == null) return;
              final booking = await ref
                  .read(bookingRepositoryProvider)
                  .createBooking(
                    customerId: user.id,
                    serviceId: draftState.serviceId,
                    addressId: draftState.addressId!,
                    scheduledDate: draftState.scheduledDate ?? DateTime.now(),
                    timeSlotLabel: draftState.timeSlotLabel ?? timeSlots.first,
                    notes: draftState.notes,
                  );
              ref.read(bookingDraftProvider.notifier).clear();
              if (!context.mounted) return;
              setState(() => _loading = false);
              context.go('/customer/booking/${booking.id}');
            },
          ),
        ],
      ),
    );
  }
}
