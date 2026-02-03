// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BookingImpl _$$BookingImplFromJson(Map<String, dynamic> json) =>
    _$BookingImpl(
      id: json['id'] as String,
      customerId: json['customerId'] as String,
      providerId: json['providerId'] as String?,
      serviceId: json['serviceId'] as String,
      addressId: json['addressId'] as String,
      scheduledDate: DateTime.parse(json['scheduledDate'] as String),
      timeSlotLabel: json['timeSlotLabel'] as String,
      notes: json['notes'] as String?,
      paymentMethod: json['paymentMethod'] as String? ?? 'cash',
      priceEstimate: (json['priceEstimate'] as num?)?.toDouble(),
      finalPrice: (json['finalPrice'] as num?)?.toDouble(),
      status:
          $enumDecodeNullable(_$BookingStatusEnumMap, json['status']) ??
          BookingStatus.pending,
      acceptedAt: json['acceptedAt'] == null
          ? null
          : DateTime.parse(json['acceptedAt'] as String),
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$BookingImplToJson(_$BookingImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerId': instance.customerId,
      'providerId': instance.providerId,
      'serviceId': instance.serviceId,
      'addressId': instance.addressId,
      'scheduledDate': instance.scheduledDate.toIso8601String(),
      'timeSlotLabel': instance.timeSlotLabel,
      'notes': instance.notes,
      'paymentMethod': instance.paymentMethod,
      'priceEstimate': instance.priceEstimate,
      'finalPrice': instance.finalPrice,
      'status': _$BookingStatusEnumMap[instance.status]!,
      'acceptedAt': instance.acceptedAt?.toIso8601String(),
      'startedAt': instance.startedAt?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$BookingStatusEnumMap = {
  BookingStatus.pending: 'pending',
  BookingStatus.accepted: 'accepted',
  BookingStatus.inProgress: 'inProgress',
  BookingStatus.completed: 'completed',
  BookingStatus.cancelled: 'cancelled',
  BookingStatus.rejected: 'rejected',
};
