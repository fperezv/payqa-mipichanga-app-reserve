import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(nullable: true)
class ExtrasResponse {

  int createDate;
  String description;
  int id;
  String name;
  int quantity;
  int updateDate;
  String value;

  ExtrasResponse({ this.id, this.createDate, this.description, this.name, this.quantity, this.updateDate, this.value });

  factory ExtrasResponse.fromJson(dynamic json) {
    return ExtrasResponse(
      id: json['id'] != null ? json['id'] : 0,
      name: json['name'] != null ? json['name'] : "",
      createDate: json['createDate'] != null ? json['createDate'] : 0,
      description: json['description'] != null ? json['description'] : "",
      quantity: json['quantity'] != null ? json['quantity'] : 0,
      updateDate: json['updateDate'] != null ? json['updateDate'] : 0,
      value: json['value'] != null ? json['value'] : "",
    );
  }

}