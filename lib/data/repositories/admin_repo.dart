import '../../models/booking.dart';
import '../../models/enums.dart';
import '../../models/provider_profile.dart';
import '../demo_backend/demo_backend.dart';

class AdminRepository {
  AdminRepository(this._backend);

  final DemoBackend _backend;

  Stream<List<ProviderProfile>> watchProviders() => _backend.watchProviders();

  Future<List<Booking>> fetchAllBookings() => _backend.fetchAllBookings();

  Future<ProviderProfile> approveProvider(String providerId) =>
      _backend.approveProvider(providerId);

  Future<Booking> forceStatus(String bookingId, BookingStatus status) =>
      _backend.adminForceStatus(bookingId, status);

  Future<Booking> createSampleBooking() => _backend.createSampleBookingForDemo();
}
