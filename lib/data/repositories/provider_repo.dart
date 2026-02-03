import '../../models/booking.dart';
import '../../models/enums.dart';
import '../../models/provider_profile.dart';
import '../demo_backend/demo_backend.dart';

class ProviderRepository {
  ProviderRepository(this._backend);

  final DemoBackend _backend;

  Stream<List<Booking>> watchJobs(String providerId) =>
      _backend.watchProviderJobs(providerId);

  Future<List<Booking>> fetchJobs(String providerId) =>
      _backend.fetchProviderJobs(providerId);

  Future<List<Booking>> fetchAllBookings(String providerId) =>
      _backend.fetchProviderBookings(providerId);

  Future<Booking> acceptBooking(String providerId, String bookingId) =>
      _backend.acceptBooking(providerId, bookingId);

  Future<Booking> updateStatus({
    required String providerId,
    required String bookingId,
    required BookingStatus status,
  }) => _backend.updateBookingStatus(
        providerId: providerId,
        bookingId: bookingId,
        status: status,
      );

  Future<ProviderProfile> approveProvider(String providerId) =>
      _backend.approveProvider(providerId);

  Future<ProviderProfile> toggleOnline(String providerId, bool isOnline) =>
      _backend.toggleProviderOnline(providerId, isOnline);

  Future<ProviderProfile?> fetchProfile(String providerId) =>
      _backend.getProviderProfile(providerId);
}
