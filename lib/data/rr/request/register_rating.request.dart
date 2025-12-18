import 'package:flutter/material.dart';

import 'base.request.dart';

class RegisterRatingRequest implements BaseRequest {

  int reserveId;
  double stars;

  RegisterRatingRequest({
    @required this.reserveId,
    @required this.stars
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      "reserveId": reserveId,
      "stars": stars
    };
  }

}