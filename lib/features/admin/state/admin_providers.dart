import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../models/booking.dart';
import '../../../models/category.dart';
import '../../../models/provider_profile.dart';
import '../../../models/service.dart';

final adminProvidersProvider = StreamProvider<List<ProviderProfile>>((ref) {
  final repo = ref.read(adminRepositoryProvider);
  return repo.watchProviders();
});

final adminBookingsProvider = FutureProvider<List<Booking>>((ref) async {
  final repo = ref.read(adminRepositoryProvider);
  return repo.fetchAllBookings();
});

final adminCategoriesProvider = FutureProvider<List<Category>>((ref) async {
  final repo = ref.read(catalogRepositoryProvider);
  return repo.fetchCategories();
});

final adminServicesProvider =
    FutureProvider.family<List<Service>, String>((ref, categoryId) async {
  final repo = ref.read(catalogRepositoryProvider);
  return repo.fetchServicesByCategory(categoryId);
});
