import 'dart:async';
import 'dart:math';

import '../../models/address.dart';
import '../../models/booking.dart';
import '../../models/booking_event.dart';
import '../../models/category.dart';
import '../../models/enums.dart';
import '../../models/notification_item.dart';
import '../../models/provider_profile.dart';
import '../../models/review.dart';
import '../../models/service.dart';
import '../../models/user_profile.dart';
import 'seed_data.dart';

class DemoBackend {
  DemoBackend._();

  static final DemoBackend instance = DemoBackend._();

  final Random _random = Random();
  bool _seeded = false;

  final List<Category> _categories = [];
  final List<Service> _services = [];
  final List<UserProfile> _users = [];
  final List<ProviderProfile> _providers = [];
  final List<Address> _addresses = [];
  final List<Booking> _bookings = [];
  final List<BookingEvent> _bookingEvents = [];
  final List<Review> _reviews = [];
  final List<NotificationItem> _notifications = [];

  final StreamController<List<Booking>> _bookingsController =
      StreamController.broadcast();
  final StreamController<List<NotificationItem>> _notificationsController =
      StreamController.broadcast();
  final StreamController<List<ProviderProfile>> _providersController =
      StreamController.broadcast();

  Future<void> ensureSeeded() async {
    if (_seeded) return;
    final seed = DemoSeedData.create();
    _categories.addAll(seed.categories);
    _services.addAll(seed.services);
    _users.addAll(seed.users);
    _providers.addAll(seed.providers);
    _addresses.addAll(seed.addresses);
    _bookings.addAll(seed.bookings);
    _bookingEvents.addAll(seed.bookingEvents);
    _reviews.addAll(seed.reviews);
    _notifications.addAll(seed.notifications);
    _seeded = true;
    _emitAll();
  }

  void _emitAll() {
    _bookingsController.add(List.unmodifiable(_bookings));
    _notificationsController.add(List.unmodifiable(_notifications));
    _providersController.add(List.unmodifiable(_providers));
  }

  Future<T> _simulate<T>(T Function() action) async {
    await Future.delayed(Duration(milliseconds: 300 + _random.nextInt(500)));
    return action();
  }

  Future<List<Category>> fetchCategories() async {
    await ensureSeeded();
    return _simulate(() => List.unmodifiable(_categories));
  }

  Future<List<Service>> fetchServicesByCategory(String categoryId) async {
    await ensureSeeded();
    return _simulate(() =>
        _services.where((service) => service.categoryId == categoryId).toList());
  }

  Future<List<Service>> searchServices(String query) async {
    await ensureSeeded();
    final normalized = query.toLowerCase();
    return _simulate(() => _services
        .where((service) =>
            service.name.toLowerCase().contains(normalized) ||
            service.description.toLowerCase().contains(normalized))
        .toList());
  }

  Future<UserProfile> getUserByRole(UserRole role) async {
    await ensureSeeded();
    return _simulate(() =>
        _users.firstWhere((profile) => profile.role == role));
  }

  Future<ProviderProfile?> getProviderProfile(String providerId) async {
    await ensureSeeded();
    return _simulate(
        () => _providers.where((p) => p.id == providerId).firstOrNull);
  }

  Future<List<Address>> fetchAddresses(String userId) async {
    await ensureSeeded();
    return _simulate(
        () => _addresses.where((addr) => addr.userId == userId).toList());
  }

  Future<Address> upsertAddress(Address address) async {
    await ensureSeeded();
    return _simulate(() {
      final index = _addresses.indexWhere((a) => a.id == address.id);
      if (index == -1) {
        _addresses.add(address);
        return address;
      }
      _addresses[index] = address;
      return address;
    });
  }

  Stream<List<Booking>> watchCustomerBookings(String customerId) async* {
    await ensureSeeded();
    yield _bookings.where((b) => b.customerId == customerId).toList();
    yield* _bookingsController.stream.map((_) =>
        _bookings.where((b) => b.customerId == customerId).toList());
  }

  Stream<List<Booking>> watchProviderJobs(String providerId) async* {
    await ensureSeeded();
    yield _providerJobs(providerId);
    yield* _bookingsController.stream.map((_) => _providerJobs(providerId));
  }

  Stream<List<ProviderProfile>> watchProviders() async* {
    await ensureSeeded();
    yield List.unmodifiable(_providers);
    yield* _providersController.stream.map((_) => List.unmodifiable(_providers));
  }

  Stream<List<NotificationItem>> watchNotifications(String userId) async* {
    await ensureSeeded();
    yield _notifications.where((n) => n.userId == userId).toList();
    yield* _notificationsController.stream.map((_) =>
        _notifications.where((n) => n.userId == userId).toList());
  }

  Future<List<Booking>> fetchCustomerBookings(String customerId) async {
    await ensureSeeded();
    return _simulate(
        () => _bookings.where((b) => b.customerId == customerId).toList());
  }

  Future<List<Booking>> fetchProviderJobs(String providerId) async {
    await ensureSeeded();
    return _simulate(() => _providerJobs(providerId));
  }

  Future<List<Booking>> fetchProviderBookings(String providerId) async {
    await ensureSeeded();
    return _simulate(
        () => _bookings.where((b) => b.providerId == providerId).toList());
  }

  Future<List<Booking>> fetchAllBookings() async {
    await ensureSeeded();
    return _simulate(() => List.unmodifiable(_bookings));
  }

  List<Booking> _providerJobs(String providerId) {
    final provider = _providers.firstWhere((p) => p.id == providerId,
        orElse: () => const ProviderProfile(
              id: 'missing',
              bio: '',
              serviceArea: '',
            ));
    final assigned = _bookings
        .where((b) => b.providerId == providerId)
        .where((b) => b.status != BookingStatus.completed)
        .toList();

    final eligiblePending = provider.isApproved && provider.isOnline
        ? _bookings
            .where((b) => b.status == BookingStatus.pending)
            .where((b) => provider.serviceIds.contains(b.serviceId))
            .toList()
        : <Booking>[];

    return [...assigned, ...eligiblePending];
  }

  Future<Booking> createBooking({
    required String customerId,
    required String serviceId,
    required String addressId,
    required DateTime scheduledDate,
    required String timeSlotLabel,
    String? notes,
  }) async {
    await ensureSeeded();
    return _simulate(() {
      final now = DateTime.now();
      final service = _services.firstWhere((s) => s.id == serviceId);
      final booking = Booking(
        id: 'book_${now.millisecondsSinceEpoch}',
        customerId: customerId,
        providerId: null,
        serviceId: serviceId,
        addressId: addressId,
        scheduledDate: scheduledDate,
        timeSlotLabel: timeSlotLabel,
        notes: notes,
        paymentMethod: 'cash',
        priceEstimate: service.basePrice,
        status: BookingStatus.pending,
        createdAt: now,
        updatedAt: now,
      );
      _bookings.add(booking);
      _bookingEvents.add(BookingEvent(
        id: 'evt_${now.microsecondsSinceEpoch}',
        bookingId: booking.id,
        actorRole: UserRole.customer,
        actorId: customerId,
        toStatus: BookingStatus.pending,
        note: 'Booking requested',
        createdAt: now,
      ));
      _notifications.add(NotificationItem(
        id: 'not_${now.microsecondsSinceEpoch}',
        userId: customerId,
        title: 'Booking requested',
        body: 'We are finding the best provider for you.',
        type: NotificationType.bookingUpdate,
        data: {'bookingId': booking.id},
        createdAt: now,
      ));
      _emitAll();
      return booking;
    });
  }

  Future<Booking> acceptBooking(String providerId, String bookingId) async {
    await ensureSeeded();
    return _simulate(() {
      final providerIndex = _providers.indexWhere((p) => p.id == providerId);
      if (providerIndex == -1) throw Exception('Provider not found');
      final provider = _providers[providerIndex];
      if (!provider.isApproved || !provider.isOnline) {
        throw Exception('Provider is not approved or online');
      }
      final bookingIndex = _bookings.indexWhere((b) => b.id == bookingId);
      if (bookingIndex == -1) throw Exception('Booking not found');
      final booking = _bookings[bookingIndex];
      if (booking.status != BookingStatus.pending) {
        throw Exception('Booking already accepted');
      }
      final now = DateTime.now();
      final updated = booking.copyWith(
        providerId: providerId,
        status: BookingStatus.accepted,
        acceptedAt: now,
        updatedAt: now,
      );
      _bookings[bookingIndex] = updated;
      _bookingEvents.add(BookingEvent(
        id: 'evt_${now.microsecondsSinceEpoch}',
        bookingId: bookingId,
        actorRole: UserRole.provider,
        actorId: providerId,
        fromStatus: BookingStatus.pending,
        toStatus: BookingStatus.accepted,
        createdAt: now,
      ));
      _notifications.add(NotificationItem(
        id: 'not_${now.microsecondsSinceEpoch}',
        userId: booking.customerId,
        title: 'Provider accepted',
        body: 'Your booking has been accepted.',
        type: NotificationType.bookingUpdate,
        data: {'bookingId': bookingId},
        createdAt: now,
      ));
      _emitAll();
      return updated;
    });
  }

  Future<Booking> updateBookingStatus({
    required String providerId,
    required String bookingId,
    required BookingStatus status,
  }) async {
    await ensureSeeded();
    return _simulate(() {
      final bookingIndex = _bookings.indexWhere((b) => b.id == bookingId);
      if (bookingIndex == -1) throw Exception('Booking not found');
      final booking = _bookings[bookingIndex];
      if (booking.providerId != providerId) {
        throw Exception('Not assigned to provider');
      }
      final now = DateTime.now();
      Booking updated = booking;
      if (status == BookingStatus.inProgress &&
          booking.status == BookingStatus.accepted) {
        updated = booking.copyWith(
          status: BookingStatus.inProgress,
          startedAt: now,
          updatedAt: now,
        );
      } else if (status == BookingStatus.completed &&
          booking.status == BookingStatus.inProgress) {
        updated = booking.copyWith(
          status: BookingStatus.completed,
          completedAt: now,
          updatedAt: now,
        );
      } else {
        throw Exception('Invalid status transition');
      }
      _bookings[bookingIndex] = updated;
      _bookingEvents.add(BookingEvent(
        id: 'evt_${now.microsecondsSinceEpoch}',
        bookingId: bookingId,
        actorRole: UserRole.provider,
        actorId: providerId,
        fromStatus: booking.status,
        toStatus: status,
        createdAt: now,
      ));
      _notifications.add(NotificationItem(
        id: 'not_${now.microsecondsSinceEpoch}',
        userId: booking.customerId,
        title: status == BookingStatus.completed
            ? 'Service completed'
            : 'Service in progress',
        body: status == BookingStatus.completed
            ? 'Rate your provider and share feedback.'
            : 'Your provider has started the job.',
        type: NotificationType.bookingUpdate,
        data: {'bookingId': bookingId},
        createdAt: now,
      ));
      _emitAll();
      return updated;
    });
  }

  Future<Review> submitReview({
    required String bookingId,
    required String customerId,
    required int rating,
    String? comment,
  }) async {
    await ensureSeeded();
    return _simulate(() {
      final booking = _bookings.firstWhere((b) => b.id == bookingId);
      if (booking.providerId == null) {
        throw Exception('Provider not assigned');
      }
      final now = DateTime.now();
      final review = Review(
        id: 'rev_${now.microsecondsSinceEpoch}',
        bookingId: bookingId,
        customerId: customerId,
        providerId: booking.providerId!,
        rating: rating,
        comment: comment,
        createdAt: now,
      );
      _reviews.add(review);
      final providerIndex =
          _providers.indexWhere((p) => p.id == booking.providerId);
      if (providerIndex != -1) {
        final provider = _providers[providerIndex];
        final totalJobs = provider.totalJobs + 1;
        final avgRating =
            ((provider.avgRating * provider.totalJobs) + rating) / totalJobs;
        _providers[providerIndex] = provider.copyWith(
          totalJobs: totalJobs,
          avgRating: avgRating,
        );
      }
      _emitAll();
      return review;
    });
  }

  Future<ProviderProfile> approveProvider(String providerId) async {
    await ensureSeeded();
    return _simulate(() {
      final index = _providers.indexWhere((p) => p.id == providerId);
      if (index == -1) throw Exception('Provider not found');
      final updated = _providers[index].copyWith(isApproved: true);
      _providers[index] = updated;
      _notifications.add(NotificationItem(
        id: 'not_${DateTime.now().microsecondsSinceEpoch}',
        userId: providerId,
        title: 'You are approved',
        body: 'Go online to start accepting jobs.',
        type: NotificationType.approval,
        createdAt: DateTime.now(),
      ));
      _emitAll();
      return updated;
    });
  }

  Future<ProviderProfile> toggleProviderOnline(
      String providerId, bool isOnline) async {
    await ensureSeeded();
    return _simulate(() {
      final index = _providers.indexWhere((p) => p.id == providerId);
      if (index == -1) throw Exception('Provider not found');
      final updated = _providers[index].copyWith(isOnline: isOnline);
      _providers[index] = updated;
      _emitAll();
      return updated;
    });
  }

  Future<Booking> adminForceStatus(
      String bookingId, BookingStatus status) async {
    await ensureSeeded();
    return _simulate(() {
      final index = _bookings.indexWhere((b) => b.id == bookingId);
      if (index == -1) throw Exception('Booking not found');
      final booking = _bookings[index];
      final now = DateTime.now();
      final updated = booking.copyWith(
        status: status,
        updatedAt: now,
        completedAt: status == BookingStatus.completed ? now : booking.completedAt,
      );
      _bookings[index] = updated;
      _bookingEvents.add(BookingEvent(
        id: 'evt_${now.microsecondsSinceEpoch}',
        bookingId: bookingId,
        actorRole: UserRole.admin,
        fromStatus: booking.status,
        toStatus: status,
        createdAt: now,
      ));
      _emitAll();
      return updated;
    });
  }

  Future<Booking> createSampleBookingForDemo() async {
    await ensureSeeded();
    final service = _services.first;
    final address = _addresses.first;
    return createBooking(
      customerId: DemoSeedData.customerId,
      serviceId: service.id,
      addressId: address.id,
      scheduledDate: DateTime.now().add(const Duration(days: 2)),
      timeSlotLabel: '1:00 PM - 2:30 PM',
      notes: 'Demo booking created by admin.',
    );
  }

  List<BookingEvent> bookingEventsFor(String bookingId) {
    return _bookingEvents
        .where((event) => event.bookingId == bookingId)
        .toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  Service serviceById(String id) {
    return _services.firstWhere((service) => service.id == id);
  }

  Category categoryById(String id) {
    return _categories.firstWhere((category) => category.id == id);
  }

  Address addressById(String id) {
    return _addresses.firstWhere((addr) => addr.id == id);
  }
}

extension _FirstOrNullExtension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
