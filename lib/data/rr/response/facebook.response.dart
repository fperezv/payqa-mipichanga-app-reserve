import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(nullable: true)
class FacebookResponse {
  String email;
  String id;
  String name;

  FacebookResponse({this.id, this.name, this.email});

  factory FacebookResponse.fromJson(dynamic json) {
    return FacebookResponse(
        id: json['id'] != null ? json['id'] : "",
        name: json['name'] != null ? json['name'] : "",
        email: json['email'] != null ? json['email'] : "");
  }
}