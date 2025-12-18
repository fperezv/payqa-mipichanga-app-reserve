import 'package:flutter/material.dart';

import 'base.request.dart';

class RegisterLocationRequest implements BaseRequest {

  int userId;
  double latitude;
  double longitude;
  double altitude;
  String contentAsJson;

  RegisterLocationRequest({
    @required this.userId,
    @required this.latitude,
    @required this.longitude,
    @required this.altitude,
    @required this.contentAsJson
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "latitude": latitude,
      "longitude": longitude,
      "altitude": altitude,
      "contentAsJson": contentAsJson
    };
  }

}