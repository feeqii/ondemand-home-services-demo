import '../../models/notification_item.dart';
import '../demo_backend/demo_backend.dart';

class NotificationRepository {
  NotificationRepository(this._backend);

  final DemoBackend _backend;

  Stream<List<NotificationItem>> watchNotifications(String userId) =>
      _backend.watchNotifications(userId);

  Future<List<NotificationItem>> fetchNotifications(String userId) =>
      _backend.watchNotifications(userId).first;
}
