import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/notification.response.dart';

@JsonSerializable(nullable: true)
class PageNotificationResponse {

  List<NotificationResponse> items;
  bool notEmpty;
  bool empty;
  int count;

  PageNotificationResponse({ this.notEmpty, this.items, this.empty, this.count });

  factory PageNotificationResponse.fromJson(dynamic json) {

    var notificationList = json['items'] as List;
    List<NotificationResponse> items = notificationList.map((item) => NotificationResponse.fromJson(item)).toList();

    return PageNotificationResponse(
        empty: json['empty'],
        count: json['count'],
        notEmpty: json['notEmpty'],
        items: json['items'] != null ? items : []
    );
  }

}