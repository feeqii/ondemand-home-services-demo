// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProviderProfileImpl _$$ProviderProfileImplFromJson(
  Map<String, dynamic> json,
) => _$ProviderProfileImpl(
  id: json['id'] as String,
  bio: json['bio'] as String,
  serviceArea: json['serviceArea'] as String,
  isApproved: json['isApproved'] as bool? ?? false,
  isOnline: json['isOnline'] as bool? ?? false,
  avgRating: (json['avgRating'] as num?)?.toDouble() ?? 0.0,
  totalJobs: (json['totalJobs'] as num?)?.toInt() ?? 0,
  serviceIds:
      (json['serviceIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$$ProviderProfileImplToJson(
  _$ProviderProfileImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'bio': instance.bio,
  'serviceArea': instance.serviceArea,
  'isApproved': instance.isApproved,
  'isOnline': instance.isOnline,
  'avgRating': instance.avgRating,
  'totalJobs': instance.totalJobs,
  'serviceIds': instance.serviceIds,
};
