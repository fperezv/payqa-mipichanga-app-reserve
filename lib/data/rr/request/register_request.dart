import 'package:flutter/material.dart';

import 'base.request.dart';

class RegisterRequest implements BaseRequest {
  String email;
  String password;
  String name;
  String lastName;
  String mobilePhone;
  int documentType;
  String documentNumber;
  String gender;
  String bornDate;

  RegisterRequest(
      {@required this.email,
      @required this.password,
      @required this.name,
      @required this.lastName,
      @required this.mobilePhone,
      @required this.documentType,
      @required this.documentNumber,
      @required this.gender,
      @required this.bornDate});

  @override
  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "password": password,
      "name": name,
      "lastName": lastName,
      "mobilePhone": mobilePhone,
      "documentType": documentType,
      "documentNumber": documentNumber,
      "gender": gender,
      "bornDate": bornDate
    };
  }
}
