import 'package:flutter/material.dart';

import 'base.request.dart';

class RegisterCommentRequest implements BaseRequest {

  int customerId;
  int fieldId;
  int reserveId;
  String description;

  RegisterCommentRequest({
    @required this.customerId,
    @required this.fieldId,
    @required this.reserveId,
    @required this.description
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      "customerId": customerId,
      "fieldId": fieldId,
      "reserveId": reserveId,
      "description": description
    };
  }

}