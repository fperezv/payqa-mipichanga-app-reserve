import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/app/ui/partial/notifications/notifications.view.dart';
import 'package:mi_pichanga/domain/repository/customer.repository.dart';
import 'package:mi_pichanga/domain/repository/notification.repository.dart';

class NotificationsPresenter {
  NotificationRepository notificationRepository;
  CustomerRepository customerRepository;
  NotificationView view;

  NotificationsPresenter(
      {this.notificationRepository, this.customerRepository});

  listNotifications() async {
    view.showLoading();

    notificationRepository.listPaginate(
        await getId(),
        (pageNotificationsResponse) => {
              view.hideLoading(),
              view.onNotificationList(pageNotificationsResponse.items)
            },
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)});
  }

  resetNotifications() async {
    view.showLoading();

    customerRepository.resetNotifications(
        await getId(),
        () => {view.hideLoading(), view.onResetNotifications()},
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)});
  }

  Future<int> getId() async {
    var id = await UserModel.getCurrentCustomerId();
    return id;
  }
}
