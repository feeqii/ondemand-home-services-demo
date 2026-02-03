import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_draft.freezed.dart';

@freezed
class BookingDraft with _$BookingDraft {
  const factory BookingDraft({
    required String serviceId,
    String? addressId,
    DateTime? scheduledDate,
    String? timeSlotLabel,
    String? notes,
  }) = _BookingDraft;
}
