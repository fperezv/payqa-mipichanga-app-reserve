import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mi_pichanga/data/rr/request/base.request.dart';

class ReserveRequest implements BaseRequest {
  String date;
  List<String> hours;

  ReserveRequest({@required this.hours, @required this.date});

  @override
  Map<String, dynamic> toJson() {
    return {"date": date, "hours": hours.cast<String>()};
  }
}
