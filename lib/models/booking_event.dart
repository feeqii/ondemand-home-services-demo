import 'package:freezed_annotation/freezed_annotation.dart';
import 'enums.dart';

part 'booking_event.freezed.dart';
part 'booking_event.g.dart';

@freezed
class BookingEvent with _$BookingEvent {
  const factory BookingEvent({
    required String id,
    required String bookingId,
    required UserRole actorRole,
    String? actorId,
    BookingStatus? fromStatus,
    required BookingStatus toStatus,
    String? note,
    required DateTime createdAt,
  }) = _BookingEvent;

  factory BookingEvent.fromJson(Map<String, dynamic> json) =>
      _$BookingEventFromJson(json);
}
