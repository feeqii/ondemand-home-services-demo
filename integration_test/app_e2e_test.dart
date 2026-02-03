import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:integration_test/integration_test.dart';

import 'package:ondemand/app/app.dart';

Future<void> pumpUntilFound(WidgetTester tester, Finder finder,
    {Duration timeout = const Duration(seconds: 12)}) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    await tester.pumpAndSettle(const Duration(milliseconds: 300));
    if (finder.evaluate().isNotEmpty) return;
  }
  throw TestFailure('Finder not found: $finder');
}

Future<void> openRoleSwitcherAndSelect(
    WidgetTester tester, String roleLabel) async {
  await tester.tap(find.byKey(const ValueKey('role-switcher')));
  await tester.pumpAndSettle();
  await tester.tap(find.text(roleLabel).last);
  await tester.pumpAndSettle();
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('End-to-end demo flow', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: OnDemandApp()));
    await tester.pumpAndSettle();

    // Auth flow
    await pumpUntilFound(tester, find.byKey(const ValueKey('auth-phone-continue')));
    await tester.tap(find.byKey(const ValueKey('auth-phone-continue')));
    await tester.pumpAndSettle();

    await pumpUntilFound(tester, find.byKey(const ValueKey('auth-otp-continue')));
    await tester.tap(find.byKey(const ValueKey('auth-otp-continue')));
    await tester.pumpAndSettle();

    // Role picker
    await pumpUntilFound(tester, find.byKey(const ValueKey('role-customer')));
    await tester.tap(find.byKey(const ValueKey('role-customer')));
    await tester.pumpAndSettle();

    // Customer: pick category + service
    await pumpUntilFound(tester, find.text('Cleaning'));
    await tester.tap(find.text('Cleaning'));
    await tester.pumpAndSettle();

    await pumpUntilFound(tester, find.text('Deep Home Cleaning'));
    await tester.tap(find.text('Deep Home Cleaning'));
    await tester.pumpAndSettle();

    await pumpUntilFound(tester, find.byKey(const ValueKey('book-service')));
    await tester.tap(find.byKey(const ValueKey('book-service')));
    await tester.pumpAndSettle();

    // Address picker
    await pumpUntilFound(tester, find.text('Home'));
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();

    // Review + confirm
    await pumpUntilFound(tester, find.byKey(const ValueKey('confirm-booking')));
    await tester.tap(find.byKey(const ValueKey('confirm-booking')));
    await tester.pumpAndSettle();

    // Switch to Admin and approve provider
    await openRoleSwitcherAndSelect(tester, 'Admin');
    await pumpUntilFound(tester, find.text('Approve provider'));
    await tester.tap(find.text('Approve provider'));
    await tester.pumpAndSettle();

    // Switch to Provider, go online, accept job
    await openRoleSwitcherAndSelect(tester, 'Provider');
    await pumpUntilFound(tester, find.byKey(const ValueKey('provider-online-toggle')));
    await tester.tap(find.byKey(const ValueKey('provider-online-toggle')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Jobs'));
    await tester.pumpAndSettle();

    await pumpUntilFound(tester, find.text('Accept'));
    await tester.tap(find.text('Accept'));
    await tester.pumpAndSettle();

    await pumpUntilFound(tester, find.text('Start'));
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();

    await pumpUntilFound(tester, find.text('Complete'));
    await tester.tap(find.text('Complete'));
    await tester.pumpAndSettle();

    // Switch back to Customer and submit rating
    await openRoleSwitcherAndSelect(tester, 'Customer');
    await tester.tap(find.text('Bookings'));
    await tester.pumpAndSettle();

    await pumpUntilFound(tester, find.textContaining('Booking #'));
    await tester.tap(find.textContaining('Booking #').first);
    await tester.pumpAndSettle();

    await pumpUntilFound(tester, find.text('Rate your provider'));
    await tester.tap(find.text('Rate your provider'));
    await tester.pumpAndSettle();

    await pumpUntilFound(tester, find.text('Submit review'));
    await tester.tap(find.text('Submit review'));
    await tester.pumpAndSettle();

    // Back on customer home
    expect(find.text('Home'), findsWidgets);
  });
}
