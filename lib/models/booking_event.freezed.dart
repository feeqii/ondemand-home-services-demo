// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

BookingEvent _$BookingEventFromJson(Map<String, dynamic> json) {
  return _BookingEvent.fromJson(json);
}

/// @nodoc
mixin _$BookingEvent {
  String get id => throw _privateConstructorUsedError;
  String get bookingId => throw _privateConstructorUsedError;
  UserRole get actorRole => throw _privateConstructorUsedError;
  String? get actorId => throw _privateConstructorUsedError;
  BookingStatus? get fromStatus => throw _privateConstructorUsedError;
  BookingStatus get toStatus => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this BookingEvent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BookingEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BookingEventCopyWith<BookingEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BookingEventCopyWith<$Res> {
  factory $BookingEventCopyWith(
    BookingEvent value,
    $Res Function(BookingEvent) then,
  ) = _$BookingEventCopyWithImpl<$Res, BookingEvent>;
  @useResult
  $Res call({
    String id,
    String bookingId,
    UserRole actorRole,
    String? actorId,
    BookingStatus? fromStatus,
    BookingStatus toStatus,
    String? note,
    DateTime createdAt,
  });
}

/// @nodoc
class _$BookingEventCopyWithImpl<$Res, $Val extends BookingEvent>
    implements $BookingEventCopyWith<$Res> {
  _$BookingEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BookingEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bookingId = null,
    Object? actorRole = null,
    Object? actorId = freezed,
    Object? fromStatus = freezed,
    Object? toStatus = null,
    Object? note = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            bookingId: null == bookingId
                ? _value.bookingId
                : bookingId // ignore: cast_nullable_to_non_nullable
                      as String,
            actorRole: null == actorRole
                ? _value.actorRole
                : actorRole // ignore: cast_nullable_to_non_nullable
                      as UserRole,
            actorId: freezed == actorId
                ? _value.actorId
                : actorId // ignore: cast_nullable_to_non_nullable
                      as String?,
            fromStatus: freezed == fromStatus
                ? _value.fromStatus
                : fromStatus // ignore: cast_nullable_to_non_nullable
                      as BookingStatus?,
            toStatus: null == toStatus
                ? _value.toStatus
                : toStatus // ignore: cast_nullable_to_non_nullable
                      as BookingStatus,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BookingEventImplCopyWith<$Res>
    implements $BookingEventCopyWith<$Res> {
  factory _$$BookingEventImplCopyWith(
    _$BookingEventImpl value,
    $Res Function(_$BookingEventImpl) then,
  ) = __$$BookingEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String bookingId,
    UserRole actorRole,
    String? actorId,
    BookingStatus? fromStatus,
    BookingStatus toStatus,
    String? note,
    DateTime createdAt,
  });
}

/// @nodoc
class __$$BookingEventImplCopyWithImpl<$Res>
    extends _$BookingEventCopyWithImpl<$Res, _$BookingEventImpl>
    implements _$$BookingEventImplCopyWith<$Res> {
  __$$BookingEventImplCopyWithImpl(
    _$BookingEventImpl _value,
    $Res Function(_$BookingEventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BookingEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bookingId = null,
    Object? actorRole = null,
    Object? actorId = freezed,
    Object? fromStatus = freezed,
    Object? toStatus = null,
    Object? note = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$BookingEventImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        bookingId: null == bookingId
            ? _value.bookingId
            : bookingId // ignore: cast_nullable_to_non_nullable
                  as String,
        actorRole: null == actorRole
            ? _value.actorRole
            : actorRole // ignore: cast_nullable_to_non_nullable
                  as UserRole,
        actorId: freezed == actorId
            ? _value.actorId
            : actorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        fromStatus: freezed == fromStatus
            ? _value.fromStatus
            : fromStatus // ignore: cast_nullable_to_non_nullable
                  as BookingStatus?,
        toStatus: null == toStatus
            ? _value.toStatus
            : toStatus // ignore: cast_nullable_to_non_nullable
                  as BookingStatus,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BookingEventImpl implements _BookingEvent {
  const _$BookingEventImpl({
    required this.id,
    required this.bookingId,
    required this.actorRole,
    this.actorId,
    this.fromStatus,
    required this.toStatus,
    this.note,
    required this.createdAt,
  });

  factory _$BookingEventImpl.fromJson(Map<String, dynamic> json) =>
      _$$BookingEventImplFromJson(json);

  @override
  final String id;
  @override
  final String bookingId;
  @override
  final UserRole actorRole;
  @override
  final String? actorId;
  @override
  final BookingStatus? fromStatus;
  @override
  final BookingStatus toStatus;
  @override
  final String? note;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'BookingEvent(id: $id, bookingId: $bookingId, actorRole: $actorRole, actorId: $actorId, fromStatus: $fromStatus, toStatus: $toStatus, note: $note, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BookingEventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.bookingId, bookingId) ||
                other.bookingId == bookingId) &&
            (identical(other.actorRole, actorRole) ||
                other.actorRole == actorRole) &&
            (identical(other.actorId, actorId) || other.actorId == actorId) &&
            (identical(other.fromStatus, fromStatus) ||
                other.fromStatus == fromStatus) &&
            (identical(other.toStatus, toStatus) ||
                other.toStatus == toStatus) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    bookingId,
    actorRole,
    actorId,
    fromStatus,
    toStatus,
    note,
    createdAt,
  );

  /// Create a copy of BookingEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BookingEventImplCopyWith<_$BookingEventImpl> get copyWith =>
      __$$BookingEventImplCopyWithImpl<_$BookingEventImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BookingEventImplToJson(this);
  }
}

abstract class _BookingEvent implements BookingEvent {
  const factory _BookingEvent({
    required final String id,
    required final String bookingId,
    required final UserRole actorRole,
    final String? actorId,
    final BookingStatus? fromStatus,
    required final BookingStatus toStatus,
    final String? note,
    required final DateTime createdAt,
  }) = _$BookingEventImpl;

  factory _BookingEvent.fromJson(Map<String, dynamic> json) =
      _$BookingEventImpl.fromJson;

  @override
  String get id;
  @override
  String get bookingId;
  @override
  UserRole get actorRole;
  @override
  String? get actorId;
  @override
  BookingStatus? get fromStatus;
  @override
  BookingStatus get toStatus;
  @override
  String? get note;
  @override
  DateTime get createdAt;

  /// Create a copy of BookingEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BookingEventImplCopyWith<_$BookingEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
