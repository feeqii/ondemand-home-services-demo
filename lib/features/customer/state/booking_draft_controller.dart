import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'booking_draft.dart';

class BookingDraftController extends StateNotifier<BookingDraft?> {
  BookingDraftController() : super(null);

  void startDraft(String serviceId) {
    state = BookingDraft(
      serviceId: serviceId,
      scheduledDate: DateTime.now().add(const Duration(days: 1)),
      timeSlotLabel: '9:00 AM - 11:00 AM',
    );
  }

  void setAddress(String addressId) {
    if (state == null) return;
    state = state!.copyWith(addressId: addressId);
  }

  void setSchedule(DateTime date, String timeSlot) {
    if (state == null) return;
    state = state!.copyWith(scheduledDate: date, timeSlotLabel: timeSlot);
  }

  void setNotes(String notes) {
    if (state == null) return;
    state = state!.copyWith(notes: notes);
  }

  void clear() {
    state = null;
  }
}

final bookingDraftProvider =
    StateNotifierProvider<BookingDraftController, BookingDraft?>((ref) {
  return BookingDraftController();
});
