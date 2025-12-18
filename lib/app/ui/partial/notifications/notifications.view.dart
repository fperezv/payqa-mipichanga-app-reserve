import 'package:mi_pichanga/app/ui/view/base/default.view.dart';
import 'package:mi_pichanga/data/rr/response/notification.response.dart';

abstract class NotificationView extends DefaultView {
  onNotificationList(List<NotificationResponse> notificationListResponse);

  onResetNotifications();
}
