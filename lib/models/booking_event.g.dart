// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BookingEventImpl _$$BookingEventImplFromJson(Map<String, dynamic> json) =>
    _$BookingEventImpl(
      id: json['id'] as String,
      bookingId: json['bookingId'] as String,
      actorRole: $enumDecode(_$UserRoleEnumMap, json['actorRole']),
      actorId: json['actorId'] as String?,
      fromStatus: $enumDecodeNullable(
        _$BookingStatusEnumMap,
        json['fromStatus'],
      ),
      toStatus: $enumDecode(_$BookingStatusEnumMap, json['toStatus']),
      note: json['note'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$BookingEventImplToJson(_$BookingEventImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bookingId': instance.bookingId,
      'actorRole': _$UserRoleEnumMap[instance.actorRole]!,
      'actorId': instance.actorId,
      'fromStatus': _$BookingStatusEnumMap[instance.fromStatus],
      'toStatus': _$BookingStatusEnumMap[instance.toStatus]!,
      'note': instance.note,
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$UserRoleEnumMap = {
  UserRole.customer: 'customer',
  UserRole.provider: 'provider',
  UserRole.admin: 'admin',
};

const _$BookingStatusEnumMap = {
  BookingStatus.pending: 'pending',
  BookingStatus.accepted: 'accepted',
  BookingStatus.inProgress: 'inProgress',
  BookingStatus.completed: 'completed',
  BookingStatus.cancelled: 'cancelled',
  BookingStatus.rejected: 'rejected',
};
