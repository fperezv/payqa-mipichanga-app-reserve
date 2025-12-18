import 'package:flutter/material.dart';

import 'base.request.dart';

class ChangePasswordRequest implements BaseRequest {

  String newPassword;

  ChangePasswordRequest({
    @required this.newPassword
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      "newPassword": newPassword,
    };
  }

}