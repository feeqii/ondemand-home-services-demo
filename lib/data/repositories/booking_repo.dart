import '../../models/address.dart';
import '../../models/booking.dart';
import '../../models/booking_event.dart';
import '../../models/enums.dart';
import '../../models/review.dart';
import '../demo_backend/demo_backend.dart';

class BookingRepository {
  BookingRepository(this._backend);

  final DemoBackend _backend;

  Future<List<Address>> fetchAddresses(String userId) =>
      _backend.fetchAddresses(userId);

  Future<Address> upsertAddress(Address address) =>
      _backend.upsertAddress(address);

  Stream<List<Booking>> watchCustomerBookings(String customerId) =>
      _backend.watchCustomerBookings(customerId);

  Future<List<Booking>> fetchCustomerBookings(String customerId) =>
      _backend.fetchCustomerBookings(customerId);

  Future<Booking> createBooking({
    required String customerId,
    required String serviceId,
    required String addressId,
    required DateTime scheduledDate,
    required String timeSlotLabel,
    String? notes,
  }) => _backend.createBooking(
        customerId: customerId,
        serviceId: serviceId,
        addressId: addressId,
        scheduledDate: scheduledDate,
        timeSlotLabel: timeSlotLabel,
        notes: notes,
      );

  Future<Review> submitReview({
    required String bookingId,
    required String customerId,
    required int rating,
    String? comment,
  }) =>
      _backend.submitReview(
        bookingId: bookingId,
        customerId: customerId,
        rating: rating,
        comment: comment,
      );

  List<BookingEvent> bookingEventsFor(String bookingId) =>
      _backend.bookingEventsFor(bookingId);

  Future<Booking> adminForceStatus(String bookingId, BookingStatus status) =>
      _backend.adminForceStatus(bookingId, status);
}
