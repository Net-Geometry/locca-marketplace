import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class NotificationRepositoryInterface extends RepositoryInterface {
  Future<dynamic> getNotificationList();
  void saveSeenNotificationCount(int count);
  int? getSeenNotificationCount();
}