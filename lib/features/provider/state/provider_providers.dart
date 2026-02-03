import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../features/auth/state/auth_controller.dart';
import '../../../models/booking.dart';
import '../../../models/provider_profile.dart';

final currentProviderUserProvider = Provider((ref) {
  return ref.watch(authControllerProvider).profile;
});

final providerProfileProvider = FutureProvider<ProviderProfile?>((ref) async {
  final user = ref.watch(currentProviderUserProvider);
  if (user == null) return null;
  final repo = ref.read(providerRepositoryProvider);
  return repo.fetchProfile(user.id);
});

final providerJobsProvider = StreamProvider<List<Booking>>((ref) {
  final user = ref.watch(currentProviderUserProvider);
  if (user == null) return const Stream.empty();
  final repo = ref.read(providerRepositoryProvider);
  return repo.watchJobs(user.id);
});

final providerAllBookingsProvider = FutureProvider<List<Booking>>((ref) async {
  final user = ref.watch(currentProviderUserProvider);
  if (user == null) return [];
  final repo = ref.read(providerRepositoryProvider);
  return repo.fetchAllBookings(user.id);
});
