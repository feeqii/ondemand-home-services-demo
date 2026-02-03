import 'package:flutter/material.dart';

import '../../../core/ui/components/role_switcher.dart';
import '../../../core/ui/layout/app_scaffold.dart';
import 'provider_home_screen.dart';
import 'provider_jobs_screen.dart';
import 'provider_earnings_screen.dart';

class ProviderShell extends StatefulWidget {
  const ProviderShell({super.key});

  @override
  State<ProviderShell> createState() => _ProviderShellState();
}

class _ProviderShellState extends State<ProviderShell> {
  int _index = 0;

  static const _titles = ['Provider', 'Jobs', 'Earnings'];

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
          NavigationDestination(icon: Icon(Icons.work), label: 'Jobs'),
          NavigationDestination(icon: Icon(Icons.payments), label: 'Earnings'),
        ],
      ),
      child: IndexedStack(
        index: _index,
        children: const [
          ProviderHomeScreen(),
          ProviderJobsScreen(),
          ProviderEarningsScreen(),
        ],
      ),
    );
  }
}
