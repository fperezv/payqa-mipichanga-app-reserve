import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(nullable: true)
class NotificationModel {

  String type;

  NotificationModel({ this.type });

  factory NotificationModel.fromMap(Map<String, dynamic> map) {
    if (map == null) return null;

    return NotificationModel(
        type: map["type"]
    );
  }

}