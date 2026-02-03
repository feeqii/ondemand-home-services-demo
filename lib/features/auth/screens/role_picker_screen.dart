import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/tokens.dart';
import '../../../core/ui/components/surface_card.dart';
import '../../../core/ui/layout/app_scaffold.dart';
import '../../../models/enums.dart';
import '../state/auth_controller.dart';

class RolePickerScreen extends ConsumerWidget {
  const RolePickerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppScaffold(
      appBar: AppBar(title: const Text('Choose your role')),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Switch roles instantly during the demo.',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 24),
            _RoleCard(
              key: const ValueKey('role-customer'),
              title: 'Customer',
              subtitle: 'Book services and track jobs',
              icon: Icons.home_rounded,
              onTap: () async {
                await ref
                    .read(authControllerProvider.notifier)
                    .selectRole(UserRole.customer);
                if (!context.mounted) return;
                context.go('/customer');
              },
            ),
            const SizedBox(height: 16),
            _RoleCard(
              key: const ValueKey('role-provider'),
              title: 'Provider',
              subtitle: 'Accept and complete jobs',
              icon: Icons.engineering,
              onTap: () async {
                await ref
                    .read(authControllerProvider.notifier)
                    .selectRole(UserRole.provider);
                if (!context.mounted) return;
                context.go('/provider');
              },
            ),
            const SizedBox(height: 16),
            _RoleCard(
              key: const ValueKey('role-admin'),
              title: 'Admin',
              subtitle: 'Approve providers and manage services',
              icon: Icons.admin_panel_settings,
              onTap: () async {
                await ref
                    .read(authControllerProvider.notifier)
                    .selectRole(UserRole.admin);
                if (!context.mounted) return;
                context.go('/admin');
              },
            ),
          ].animate(interval: 100.ms).fadeIn().slideY(begin: 0.1),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primary, size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.muted),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}
