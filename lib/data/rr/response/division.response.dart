import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(nullable: true)
class DivisionResponse {

  int createDate;
  String description;
  int id;
  String name;
  int quantity;
  int updateDate;

  DivisionResponse({ this.id, this.description, this.name, this.createDate, this.quantity, this.updateDate });

  factory DivisionResponse.fromJson(dynamic json) {
    return DivisionResponse(
      id: json['id'] != null ? json['id'] : 0,
      name: json['name'] != null ? json['name'] : "",
      description: json['description'] != null ? json['description'] : "",
      updateDate: json['updateDate'] != null ? json['updateDate'] : 0,
      quantity: json['quantity'] != null ? json['quantity'] : 0,
      createDate: json['createDate'] != null ? json['createDate'] : 0,
    );
  }

}