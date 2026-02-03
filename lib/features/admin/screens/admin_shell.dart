import 'package:flutter/material.dart';

import '../../../core/ui/components/role_switcher.dart';
import '../../../core/ui/layout/app_scaffold.dart';
import 'admin_dashboard_screen.dart';
import 'admin_providers_screen.dart';
import 'admin_services_screen.dart';
import 'admin_bookings_screen.dart';
import 'admin_reports_screen.dart';

class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _index = 0;

  static const _titles = [
    'Dashboard',
    'Providers',
    'Services',
    'Bookings',
    'Reports',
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
          NavigationDestination(icon: Icon(Icons.dashboard), label: 'Overview'),
          NavigationDestination(icon: Icon(Icons.verified_user), label: 'Providers'),
          NavigationDestination(icon: Icon(Icons.design_services), label: 'Services'),
          NavigationDestination(icon: Icon(Icons.book), label: 'Bookings'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Reports'),
        ],
      ),
      child: IndexedStack(
        index: _index,
        children: const [
          AdminDashboardScreen(),
          AdminProvidersScreen(),
          AdminServicesScreen(),
          AdminBookingsScreen(),
          AdminReportsScreen(),
        ],
      ),
    );
  }
}
