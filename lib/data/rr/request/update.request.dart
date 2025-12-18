import 'package:flutter/material.dart';

import 'base.request.dart';

class UpdateRequest implements BaseRequest {
  int id;
  int userId;
  String email;
  String name;
  String lastName;
  String mobilePhone;
  int documentType;
  String documentNumber;
  String bornDate;
  String gender;

  UpdateRequest(
      {@required this.id,
      @required this.userId,
      @required this.email,
      @required this.name,
      @required this.lastName,
      @required this.mobilePhone,
      @required this.documentType,
      @required this.documentNumber,
      @required this.bornDate,
      @required this.gender});

  @override
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "userId": userId,
      "email": email,
      "name": name,
      "lastName": lastName,
      "mobilePhone": mobilePhone,
      "documentType": documentType,
      "documentNumber": documentNumber,
      "bornDate": bornDate,
      "gender": gender
    };
  }
}
