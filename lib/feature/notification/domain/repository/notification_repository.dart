import 'dart:ui';

abstract class NotificationRepository {
  Future<void> initialize();

  Future<String?> getFcmToken();
}