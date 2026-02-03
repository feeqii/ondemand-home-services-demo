import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/tokens.dart';
import '../../../app/app_providers.dart';
import '../../../core/ui/components/app_button.dart';
import '../../../core/ui/components/app_text_field.dart';
import '../../../models/address.dart';
import '../state/customer_providers.dart';

class AddressFormScreen extends ConsumerStatefulWidget {
  const AddressFormScreen({super.key});

  @override
  ConsumerState<AddressFormScreen> createState() => _AddressFormScreenState();
}

class _AddressFormScreenState extends ConsumerState<AddressFormScreen> {
  final _label = TextEditingController(text: 'Home');
  final _line1 = TextEditingController(text: '');
  final _city = TextEditingController(text: 'Metropolis');
  final _state = TextEditingController(text: 'CA');
  final _zip = TextEditingController(text: '');

  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Add address')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        children: [
          AppTextField(label: 'Label', controller: _label),
          const SizedBox(height: 12),
          AppTextField(label: 'Address line', controller: _line1),
          const SizedBox(height: 12),
          AppTextField(label: 'City', controller: _city),
          const SizedBox(height: 12),
          AppTextField(label: 'State', controller: _state),
          const SizedBox(height: 12),
          AppTextField(
            label: 'Postal code',
            controller: _zip,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 20),
          PrimaryButton(
            label: _saving ? 'Saving...' : 'Save address',
            isLoading: _saving,
            onPressed: user == null
                ? null
                : () async {
                    setState(() => _saving = true);
                    final address = Address(
                      id: 'addr_${DateTime.now().millisecondsSinceEpoch}',
                      userId: user.id,
                      label: _label.text.trim().isEmpty
                          ? 'Home'
                          : _label.text.trim(),
                      line1: _line1.text.trim().isEmpty
                          ? 'New address'
                          : _line1.text.trim(),
                      city: _city.text.trim().isEmpty
                          ? 'Metropolis'
                          : _city.text.trim(),
                      state: _state.text.trim().isEmpty
                          ? 'CA'
                          : _state.text.trim(),
                      postalCode: _zip.text.trim().isEmpty
                          ? '00000'
                          : _zip.text.trim(),
                      isDefault: false,
                    );
                    await ref
                        .read(bookingRepositoryProvider)
                        .upsertAddress(address);
                    if (!context.mounted) return;
                    setState(() => _saving = false);
                    context.pop();
                  },
          ),
        ],
      ),
    );
  }
}
