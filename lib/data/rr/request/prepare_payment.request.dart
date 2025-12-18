import 'package:flutter/material.dart';
import 'package:mi_pichanga/data/rr/request/base.request.dart';

class PreparePaymentRequest implements BaseRequest {

  int reserveId;
  int customerId;
  String ip;

  PreparePaymentRequest({
    @required this.reserveId,
    @required this.customerId,
    this.ip
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      "ip": this.ip,
      "reserveId": this.reserveId,
      "customerId": this.customerId
    };
  }

}