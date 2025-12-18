import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/partial/notifications/notifications.presenter.dart';
import 'package:mi_pichanga/app/ui/partial/notifications/notifications.view.dart';
import 'package:mi_pichanga/app/ui/row/notification.row.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/notification.response.dart';
import 'package:mi_pichanga/domain/repository/customer.repository.dart';
import 'package:mi_pichanga/domain/repository/notification.repository.dart';
import 'package:mi_pichanga/main.dart';

class NotificationsPartial extends StatefulWidget {
  int index;

  NotificationsPartial({this.index});

  @override
  _NotificationsPartialState createState() => _NotificationsPartialState();
}

class _NotificationsPartialState extends State<NotificationsPartial>
    implements NotificationView {
  List<NotificationResponse> _notificationList;
  NotificationsPresenter _notificationsPresenter;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.index == 3) {
      _notificationsPresenter.listNotifications();
    }
  }

  @override
  void didUpdateWidget(covariant NotificationsPartial oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.index == 3) {
      _notificationsPresenter.listNotifications();
    }
  }

  @override
  void initState() {
    super.initState();

    _notificationList = [];

    _notificationsPresenter = NotificationsPresenter(
        notificationRepository: NotificationRepository(),
        customerRepository: CustomerRepository());
    _notificationsPresenter.view = this;
  }

  @override
  Widget build(BuildContext context) {
    return new Scaffold(
        body: Scaffold(
      backgroundColor: ColorsApp.ultraLightPurple,
      body: SafeArea(
        child: ListView.builder(
            itemCount: _notificationList.length,
            itemBuilder: (BuildContext context, int index) {
              return NotificationRow(notification: _notificationList[index]);
            }),
      ),
    ));
  }

  @override
  hideLoading() {}

  @override
  onError(String message) {
    DialogHelper.exit(context, Strings.slNotifications, message);
  }

  @override
  onNotificationList(List<NotificationResponse> notificationListResponse) {
    setState(() {
      _notificationList = notificationListResponse;
      if (widget.index == 3) {
        _notificationsPresenter.resetNotifications();
      }
    });
  }

  @override
  showLoading() {}

  @override
  onResetNotifications() {}

  @override
  onNoContent() async {
    var result =
        await DialogHelper.exit(context, Strings.error, Strings.sessionExpired);
    if (result == true) {
      MiPichanga.logout(context);
    }
  }
}
