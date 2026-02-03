import 'package:flutter/material.dart';

import '../../../core/ui/components/role_switcher.dart';
import '../../../core/ui/layout/app_scaffold.dart';
import 'customer_home_screen.dart';
import 'customer_bookings_screen.dart';
import 'customer_notifications_screen.dart';
import 'customer_profile_screen.dart';

class CustomerShell extends StatefulWidget {
  const CustomerShell({super.key});

  @override
  State<CustomerShell> createState() => _CustomerShellState();
}

class _CustomerShellState extends State<CustomerShell> {
  int _index = 0;

  static const _titles = [
    'Home',
    'My Bookings',
    'Notifications',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: Text(_titles[_index]),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: RoleSwitcher(),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) => setState(() => _index = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.receipt_long), label: 'Bookings'),
          NavigationDestination(icon: Icon(Icons.notifications), label: 'Inbox'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      child: IndexedStack(
        index: _index,
        children: const [
          CustomerHomeScreen(),
          CustomerBookingsScreen(),
          CustomerNotificationsScreen(),
          CustomerProfileScreen(),
        ],
      ),
    );
  }
}
