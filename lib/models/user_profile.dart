import 'package:freezed_annotation/freezed_annotation.dart';
import 'enums.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String id,
    required UserRole role,
    required String fullName,
    required String phone,
    String? photoUrl,
    @Default(false) bool isSuspended,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}
