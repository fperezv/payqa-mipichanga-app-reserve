import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(nullable: true)
class DetailReserveResponse {

  String startHour;
  int id;
  String endHour;

  DetailReserveResponse({this.startHour, this.endHour, this.id});

  factory DetailReserveResponse.fromJson(dynamic json) {
    return DetailReserveResponse(
        startHour: json['startHour'],
        endHour: json['endHour'],
        id: json['id'] != null ? json['id'] : 0);
  }

  Map<String, dynamic> toJson() {
    return {
      "endHour": endHour,
      "startHour": startHour,
      "id": id,
    };
  }

}