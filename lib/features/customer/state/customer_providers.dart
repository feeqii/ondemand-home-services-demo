import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../features/auth/state/auth_controller.dart';
import '../../../models/address.dart';
import '../../../models/booking.dart';
import '../../../models/category.dart';
import '../../../models/notification_item.dart';
import '../../../models/service.dart';

final currentUserProvider = Provider((ref) {
  return ref.watch(authControllerProvider).profile;
});

final categoriesProvider = FutureProvider<List<Category>>((ref) async {
  final repo = ref.read(catalogRepositoryProvider);
  return repo.fetchCategories();
});

final servicesByCategoryProvider =
    FutureProvider.family<List<Service>, String>((ref, categoryId) async {
  final repo = ref.read(catalogRepositoryProvider);
  return repo.fetchServicesByCategory(categoryId);
});

final customerBookingsProvider = StreamProvider<List<Booking>>((ref) {
  final user = ref.watch(currentUserProvider);
  final repo = ref.read(bookingRepositoryProvider);
  if (user == null) return const Stream.empty();
  return repo.watchCustomerBookings(user.id);
});

final customerAddressesProvider = FutureProvider<List<Address>>((ref) async {
  final user = ref.watch(currentUserProvider);
  final repo = ref.read(bookingRepositoryProvider);
  if (user == null) return [];
  return repo.fetchAddresses(user.id);
});

final customerNotificationsProvider = StreamProvider<List<NotificationItem>>((ref) {
  final user = ref.watch(currentUserProvider);
  final repo = ref.read(notificationRepositoryProvider);
  if (user == null) return const Stream.empty();
  return repo.watchNotifications(user.id);
});
