import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(nullable: true)
class HoursResponse {
  List<dynamic> hours;

  HoursResponse({ this.hours });

  factory HoursResponse.fromJson(dynamic json) {
    return HoursResponse(hours: json['hours'].cast<String>());
  }

  Map<String, dynamic> toJson() => {'hours': hours};
}
