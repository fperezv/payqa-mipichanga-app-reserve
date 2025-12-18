import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:mi_pichanga/app/model/hours.model.dart';

import 'base.request.dart';

class RegisterReserveRequest implements BaseRequest {
  String date;
  List<Hours> hours;
  int fieldId;
  int customerId;
  double price;

  RegisterReserveRequest(
      {@required this.date,
      @required this.hours,
      @required this.fieldId,
      @required this.customerId,
      @required this.price});

  @override
  Map<String, dynamic> toJson() {
    return {
      "date": date,
      "hours": hours.map((h) => h.toJson()).toList(),
      "fieldId": fieldId,
      "customerId": customerId,
      "price": price,
    };
  }
}
