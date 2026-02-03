import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../models/enums.dart';
import '../../../models/user_profile.dart';
import 'auth_state.dart';

class AuthController extends StateNotifier<AuthState> {
  AuthController(this._ref) : super(const AuthState());

  final Ref _ref;

  void setPhone(String phone) {
    state = state.copyWith(phone: phone);
  }

  Future<void> verifyOtp() async {
    state = state.copyWith(isAuthenticated: true);
  }

  Future<void> selectRole(UserRole role) async {
    final backend = _ref.read(demoBackendProvider);
    final UserProfile profile = await backend.getUserByRole(role);
    state = state.copyWith(role: role, profile: profile);
  }

  Future<void> switchRole(UserRole role) async {
    await selectRole(role);
  }

  void signOut() {
    state = const AuthState();
  }
}

final authControllerProvider =
    StateNotifierProvider<AuthController, AuthState>((ref) {
  return AuthController(ref);
});
