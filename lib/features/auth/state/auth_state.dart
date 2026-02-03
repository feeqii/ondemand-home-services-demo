import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../models/enums.dart';
import '../../../models/user_profile.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState({
    @Default(false) bool isAuthenticated,
    UserRole? role,
    String? phone,
    UserProfile? profile,
  }) = _AuthState;
}
