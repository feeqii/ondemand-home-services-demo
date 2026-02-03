import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/admin/screens/admin_shell.dart';
import '../features/auth/screens/otp_screen.dart';
import '../features/auth/screens/phone_input_screen.dart';
import '../features/auth/screens/role_picker_screen.dart';
import '../features/customer/screens/address_form_screen.dart';
import '../features/customer/screens/address_picker_screen.dart';
import '../features/customer/screens/booking_detail_screen.dart';
import '../features/customer/screens/booking_review_screen.dart';
import '../features/customer/screens/category_detail_screen.dart';
import '../features/customer/screens/customer_shell.dart';
import '../features/customer/screens/rating_screen.dart';
import '../features/customer/screens/service_detail_screen.dart';
import '../features/provider/screens/job_detail_screen.dart';
import '../features/provider/screens/provider_shell.dart';
import '../features/auth/state/auth_controller.dart';
import '../models/enums.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authNotifier = ref.read(authControllerProvider.notifier);

  return GoRouter(
    initialLocation: '/auth/phone',
    refreshListenable: GoRouterRefreshStream(authNotifier.stream),
    redirect: (context, state) {
      final authState = ref.read(authControllerProvider);
      final location = state.matchedLocation;
      final loggedIn = authState.isAuthenticated;
      final hasRole = authState.role != null;
      final isAuthRoute = location.startsWith('/auth');

      if (!loggedIn) {
        return isAuthRoute ? null : '/auth/phone';
      }

      if (!hasRole) {
        return location == '/auth/role' ? null : '/auth/role';
      }

      final roleBase = '/${authState.role!.name}';
      if (isAuthRoute) return roleBase;
      if (!location.startsWith(roleBase)) return roleBase;
      return null;
    },
    routes: [
      GoRoute(
        path: '/auth/phone',
        builder: (_, __) => const PhoneInputScreen(),
      ),
      GoRoute(
        path: '/auth/otp',
        builder: (_, __) => const OtpScreen(),
      ),
      GoRoute(
        path: '/auth/role',
        builder: (_, __) => const RolePickerScreen(),
      ),
      GoRoute(
        path: '/customer',
        builder: (_, __) => const CustomerShell(),
        routes: [
          GoRoute(
            path: 'category/:id',
            builder: (_, state) =>
                CategoryDetailScreen(categoryId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: 'service/:id',
            builder: (_, state) =>
                ServiceDetailScreen(serviceId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: 'booking/:id',
            builder: (_, state) =>
                BookingDetailScreen(bookingId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: 'address',
            builder: (_, __) => const AddressPickerScreen(),
          ),
          GoRoute(
            path: 'address/new',
            builder: (_, __) => const AddressFormScreen(),
          ),
          GoRoute(
            path: 'review',
            builder: (_, __) => const BookingReviewScreen(),
          ),
          GoRoute(
            path: 'rating/:id',
            builder: (_, state) =>
                RatingScreen(bookingId: state.pathParameters['id']!),
          ),
        ],
      ),
      GoRoute(
        path: '/provider',
        builder: (_, __) => const ProviderShell(),
        routes: [
          GoRoute(
            path: 'job/:id',
            builder: (_, state) =>
                JobDetailScreen(bookingId: state.pathParameters['id']!),
          ),
        ],
      ),
      GoRoute(
        path: '/admin',
        builder: (_, __) => const AdminShell(),
      ),
    ],
    errorBuilder: (context, state) => const PhoneInputScreen(),
  );
});

String roleToPath(UserRole role) => '/${role.name}';

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
