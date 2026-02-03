import 'package:freezed_annotation/freezed_annotation.dart';
import 'enums.dart';

part 'booking.freezed.dart';
part 'booking.g.dart';

@freezed
class Booking with _$Booking {
  const factory Booking({
    required String id,
    required String customerId,
    String? providerId,
    required String serviceId,
    required String addressId,
    required DateTime scheduledDate,
    required String timeSlotLabel,
    String? notes,
    @Default('cash') String paymentMethod,
    double? priceEstimate,
    double? finalPrice,
    @Default(BookingStatus.pending) BookingStatus status,
    DateTime? acceptedAt,
    DateTime? startedAt,
    DateTime? completedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Booking;

  factory Booking.fromJson(Map<String, dynamic> json) =>
      _$BookingFromJson(json);
}
