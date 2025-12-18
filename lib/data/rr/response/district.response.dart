import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(nullable: true)
class DistrictResponse {

  int id;
  String name;
  bool active;
  int createDate;
  int updateDate;

  DistrictResponse({ this.id, this.name, this.active, this.createDate, this.updateDate });

  factory DistrictResponse.fromJson(dynamic json) {
    return DistrictResponse(
      id: json['id'] != null ? json['id'] : 0,
      name: json['name'] != null ? json['name'] : "",
      active: json['active'] != null ? json['active'] : false,
      createDate: json['createDate'] != null ? json['createDate'] : 0,
      updateDate: json['updateDate'] != null ? json['updateDate'] : 0
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'active': active,
    'createDate': createDate,
    'updateDate': updateDate
  };

}