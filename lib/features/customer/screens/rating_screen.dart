import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/tokens.dart';
import '../../../app/app_providers.dart';
import '../../../core/ui/components/app_button.dart';
import '../../../core/ui/components/app_text_field.dart';
import '../state/customer_providers.dart';

class RatingScreen extends ConsumerStatefulWidget {
  const RatingScreen({super.key, required this.bookingId});

  final String bookingId;

  @override
  ConsumerState<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends ConsumerState<RatingScreen> {
  int _rating = 5;
  final TextEditingController _controller = TextEditingController();
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Rate service')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        children: [
          Text(
            'How was your experience?',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(5, (index) {
              final value = index + 1;
              return IconButton(
                onPressed: () => setState(() => _rating = value),
                icon: Icon(
                  _rating >= value ? Icons.star : Icons.star_border,
                  color: AppColors.accent,
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: 'Share more (optional)',
            controller: _controller,
            maxLines: 3,
            hintText: 'Professional, on time, great quality...',
          ),
          const SizedBox(height: 20),
          PrimaryButton(
            label: _loading ? 'Submitting...' : 'Submit review',
            isLoading: _loading,
            onPressed: user == null
                ? null
                : () async {
                    setState(() => _loading = true);
                    await ref.read(bookingRepositoryProvider).submitReview(
                          bookingId: widget.bookingId,
                          customerId: user.id,
                          rating: _rating,
                          comment: _controller.text.trim().isEmpty
                              ? null
                              : _controller.text.trim(),
                        );
                    if (!context.mounted) return;
                    setState(() => _loading = false);
                    context.go('/customer');
                  },
          ),
        ],
      ),
    );
  }
}
