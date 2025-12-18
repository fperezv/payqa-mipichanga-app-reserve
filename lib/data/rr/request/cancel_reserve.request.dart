import 'package:flutter/material.dart';

import 'base.request.dart';

class CancelReserveRequest implements BaseRequest{

  int reserveId;
  int userId;

  CancelReserveRequest({
    @required this.reserveId,
    @required this.userId
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      "reserveId": reserveId,
      "userId": userId
    };
  }

}