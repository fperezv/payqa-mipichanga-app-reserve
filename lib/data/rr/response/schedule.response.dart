import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';

@JsonSerializable(nullable: true)
class ScheduleResponse {
  int id;
  FieldResponse field;
  String date;
  String startHour;
  String endHour;
  bool locked;
  int createDate;

  ScheduleResponse(
      {this.id,
      this.date,
      this.createDate,
      this.endHour,
      this.field,
      this.locked,
      this.startHour});

  factory ScheduleResponse.fromJson(dynamic json) {
    return ScheduleResponse(
      id: json['id'] != null ? json['id'] : 0,
      field: json['field'] != null
          ? FieldResponse.fromJson(json['field'])
          : null,
      date: json['date'] != null ? json['date'] : "",
      startHour: json['startHour'] != null ? json['startHour'] : "",
      endHour: json['endHour'] != null ? json['endHour'] : "",
      locked: json['locked'] != null ? json['locked'] : false,
      createDate: json['createDate'] != null ? json['createDate'] : 0,
    );
  }
}
