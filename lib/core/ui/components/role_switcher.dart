import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../features/auth/state/auth_controller.dart';
import '../../../models/enums.dart';

class RoleSwitcher extends ConsumerWidget {
  const RoleSwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentRole = ref.watch(authControllerProvider).role;
    return PopupMenuButton<UserRole>(
      key: const ValueKey('role-switcher'),
      tooltip: 'Switch role',
      onSelected: (role) {
        ref.read(authControllerProvider.notifier).switchRole(role);
      },
      itemBuilder: (_) => UserRole.values
          .map((role) => PopupMenuItem(
                value: role,
                child: Row(
                  children: [
                    Icon(
                      _iconFor(role),
                      size: 18,
                      color:
                          role == currentRole ? Colors.black : Colors.black54,
                    ),
                    const SizedBox(width: 8),
                    Text(_labelFor(role)),
                  ],
                ),
              ))
          .toList(),
      child: Row(
        children: [
          Icon(_iconFor(currentRole ?? UserRole.customer)),
          const SizedBox(width: 6),
          Text(_labelFor(currentRole ?? UserRole.customer)),
          const Icon(Icons.expand_more),
        ],
      ),
    );
  }

  IconData _iconFor(UserRole role) {
    switch (role) {
      case UserRole.customer:
        return Icons.home_rounded;
      case UserRole.provider:
        return Icons.engineering;
      case UserRole.admin:
        return Icons.admin_panel_settings;
    }
  }

  String _labelFor(UserRole role) {
    switch (role) {
      case UserRole.customer:
        return 'Customer';
      case UserRole.provider:
        return 'Provider';
      case UserRole.admin:
        return 'Admin';
    }
  }
}
