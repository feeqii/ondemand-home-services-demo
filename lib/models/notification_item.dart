import 'package:freezed_annotation/freezed_annotation.dart';
import 'enums.dart';

part 'notification_item.freezed.dart';
part 'notification_item.g.dart';

@freezed
class NotificationItem with _$NotificationItem {
  const factory NotificationItem({
    required String id,
    required String userId,
    required String title,
    required String body,
    @Default(NotificationType.system) NotificationType type,
    @Default(<String, dynamic>{}) Map<String, dynamic> data,
    @Default(false) bool isRead,
    required DateTime createdAt,
  }) = _NotificationItem;

  factory NotificationItem.fromJson(Map<String, dynamic> json) =>
      _$NotificationItemFromJson(json);
}
