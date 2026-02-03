import 'package:freezed_annotation/freezed_annotation.dart';

part 'provider_profile.freezed.dart';
part 'provider_profile.g.dart';

@freezed
class ProviderProfile with _$ProviderProfile {
  const factory ProviderProfile({
    required String id,
    required String bio,
    required String serviceArea,
    @Default(false) bool isApproved,
    @Default(false) bool isOnline,
    @Default(0.0) double avgRating,
    @Default(0) int totalJobs,
    @Default(<String>[]) List<String> serviceIds,
  }) = _ProviderProfile;

  factory ProviderProfile.fromJson(Map<String, dynamic> json) =>
      _$ProviderProfileFromJson(json);
}
