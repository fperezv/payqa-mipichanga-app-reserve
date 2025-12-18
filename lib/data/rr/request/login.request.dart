import 'package:flutter/material.dart';
import 'package:mi_pichanga/data/rr/request/base.request.dart';

class LoginRequest implements BaseRequest{

  String email;
  String password;

  LoginRequest({
    @required this.email,
    @required this.password
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "password": password
    };
  }

}