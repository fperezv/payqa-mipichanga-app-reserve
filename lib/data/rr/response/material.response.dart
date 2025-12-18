import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(nullable: true)
class MaterialResponse {

  int id;
  String name;
  int createDate;
  String description;
  int updateDate;

  MaterialResponse({ this.id, this.name, this.createDate, this.description, this.updateDate });

  factory MaterialResponse.fromJson(dynamic json) {
    return MaterialResponse(
      id: json['id'] != null ? json['id'] : 0,
      name: json['name'] != null ? json['name'] : "",
      description: json['description'] != null ? json['description'] : "" ,
      createDate: json['createDate'] != null ? json['createDate'] : 0,
      updateDate: json['updateDate'] != null ? json['updateDate'] : 0,
    );
  }

}