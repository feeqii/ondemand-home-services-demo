import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/tokens.dart';
import '../../../core/ui/components/empty_state.dart';
import '../../../core/ui/components/surface_card.dart';
import '../../../core/utils/format_utils.dart';
import '../state/admin_providers.dart';

class AdminServicesScreen extends ConsumerWidget {
  const AdminServicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(adminCategoriesProvider);

    return categoriesAsync.when(
      data: (categories) {
        if (categories.isEmpty) {
          return const EmptyState(
            title: 'No services yet',
            message: 'Create categories and services to start.',
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.all(AppSpacing.lg),
          itemCount: categories.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final category = categories[index];
            final servicesAsync = ref.watch(adminServicesProvider(category.id));
            return SurfaceCard(
              child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                title: Text(
                  category.name,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                children: [
                  servicesAsync.when(
                    data: (services) => Column(
                      children: services
                          .map((service) => ListTile(
                                title: Text(service.name),
                                subtitle: Text(service.description),
                                trailing: Text(formatCurrency(service.basePrice)),
                              ))
                          .toList(),
                    ),
                    loading: () => const Padding(
                      padding: EdgeInsets.all(12),
                      child: CircularProgressIndicator(),
                    ),
                    error: (_, __) => const Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('Unable to load services'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, __) => const EmptyState(
        title: 'Unable to load services',
        message: 'Please try again shortly.',
      ),
    );
  }
}
