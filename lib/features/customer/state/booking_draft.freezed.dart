// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$BookingDraft {
  String get serviceId => throw _privateConstructorUsedError;
  String? get addressId => throw _privateConstructorUsedError;
  DateTime? get scheduledDate => throw _privateConstructorUsedError;
  String? get timeSlotLabel => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Create a copy of BookingDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BookingDraftCopyWith<BookingDraft> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BookingDraftCopyWith<$Res> {
  factory $BookingDraftCopyWith(
    BookingDraft value,
    $Res Function(BookingDraft) then,
  ) = _$BookingDraftCopyWithImpl<$Res, BookingDraft>;
  @useResult
  $Res call({
    String serviceId,
    String? addressId,
    DateTime? scheduledDate,
    String? timeSlotLabel,
    String? notes,
  });
}

/// @nodoc
class _$BookingDraftCopyWithImpl<$Res, $Val extends BookingDraft>
    implements $BookingDraftCopyWith<$Res> {
  _$BookingDraftCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BookingDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceId = null,
    Object? addressId = freezed,
    Object? scheduledDate = freezed,
    Object? timeSlotLabel = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            serviceId: null == serviceId
                ? _value.serviceId
                : serviceId // ignore: cast_nullable_to_non_nullable
                      as String,
            addressId: freezed == addressId
                ? _value.addressId
                : addressId // ignore: cast_nullable_to_non_nullable
                      as String?,
            scheduledDate: freezed == scheduledDate
                ? _value.scheduledDate
                : scheduledDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            timeSlotLabel: freezed == timeSlotLabel
                ? _value.timeSlotLabel
                : timeSlotLabel // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BookingDraftImplCopyWith<$Res>
    implements $BookingDraftCopyWith<$Res> {
  factory _$$BookingDraftImplCopyWith(
    _$BookingDraftImpl value,
    $Res Function(_$BookingDraftImpl) then,
  ) = __$$BookingDraftImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String serviceId,
    String? addressId,
    DateTime? scheduledDate,
    String? timeSlotLabel,
    String? notes,
  });
}

/// @nodoc
class __$$BookingDraftImplCopyWithImpl<$Res>
    extends _$BookingDraftCopyWithImpl<$Res, _$BookingDraftImpl>
    implements _$$BookingDraftImplCopyWith<$Res> {
  __$$BookingDraftImplCopyWithImpl(
    _$BookingDraftImpl _value,
    $Res Function(_$BookingDraftImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BookingDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceId = null,
    Object? addressId = freezed,
    Object? scheduledDate = freezed,
    Object? timeSlotLabel = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$BookingDraftImpl(
        serviceId: null == serviceId
            ? _value.serviceId
            : serviceId // ignore: cast_nullable_to_non_nullable
                  as String,
        addressId: freezed == addressId
            ? _value.addressId
            : addressId // ignore: cast_nullable_to_non_nullable
                  as String?,
        scheduledDate: freezed == scheduledDate
            ? _value.scheduledDate
            : scheduledDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        timeSlotLabel: freezed == timeSlotLabel
            ? _value.timeSlotLabel
            : timeSlotLabel // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$BookingDraftImpl implements _BookingDraft {
  const _$BookingDraftImpl({
    required this.serviceId,
    this.addressId,
    this.scheduledDate,
    this.timeSlotLabel,
    this.notes,
  });

  @override
  final String serviceId;
  @override
  final String? addressId;
  @override
  final DateTime? scheduledDate;
  @override
  final String? timeSlotLabel;
  @override
  final String? notes;

  @override
  String toString() {
    return 'BookingDraft(serviceId: $serviceId, addressId: $addressId, scheduledDate: $scheduledDate, timeSlotLabel: $timeSlotLabel, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BookingDraftImpl &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId) &&
            (identical(other.addressId, addressId) ||
                other.addressId == addressId) &&
            (identical(other.scheduledDate, scheduledDate) ||
                other.scheduledDate == scheduledDate) &&
            (identical(other.timeSlotLabel, timeSlotLabel) ||
                other.timeSlotLabel == timeSlotLabel) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    serviceId,
    addressId,
    scheduledDate,
    timeSlotLabel,
    notes,
  );

  /// Create a copy of BookingDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BookingDraftImplCopyWith<_$BookingDraftImpl> get copyWith =>
      __$$BookingDraftImplCopyWithImpl<_$BookingDraftImpl>(this, _$identity);
}

abstract class _BookingDraft implements BookingDraft {
  const factory _BookingDraft({
    required final String serviceId,
    final String? addressId,
    final DateTime? scheduledDate,
    final String? timeSlotLabel,
    final String? notes,
  }) = _$BookingDraftImpl;

  @override
  String get serviceId;
  @override
  String? get addressId;
  @override
  DateTime? get scheduledDate;
  @override
  String? get timeSlotLabel;
  @override
  String? get notes;

  /// Create a copy of BookingDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BookingDraftImplCopyWith<_$BookingDraftImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
