import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(nullable: true)
class PreparePaymentResponse {

  String token;
  String sessionKey;

  PreparePaymentResponse({ this.token, this.sessionKey });

  factory PreparePaymentResponse.fromJson(dynamic json) {
    return PreparePaymentResponse(
      token: json['token'] != null ? json['token'] : null,
      sessionKey: json['sessionKey'] != null ? json['sessionKey'] : null
    );
  }

}
