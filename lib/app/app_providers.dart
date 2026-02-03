import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/demo_backend/demo_backend.dart';
import '../data/repositories/admin_repo.dart';
import '../data/repositories/booking_repo.dart';
import '../data/repositories/catalog_repo.dart';
import '../data/repositories/notification_repo.dart';
import '../data/repositories/provider_repo.dart';

final demoBackendProvider = Provider<DemoBackend>((ref) {
  return DemoBackend.instance;
});

final catalogRepositoryProvider = Provider<CatalogRepository>((ref) {
  return CatalogRepository(ref.read(demoBackendProvider));
});

final bookingRepositoryProvider = Provider<BookingRepository>((ref) {
  return BookingRepository(ref.read(demoBackendProvider));
});

final providerRepositoryProvider = Provider<ProviderRepository>((ref) {
  return ProviderRepository(ref.read(demoBackendProvider));
});

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  return AdminRepository(ref.read(demoBackendProvider));
});

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return NotificationRepository(ref.read(demoBackendProvider));
});
