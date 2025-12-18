import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(nullable: true)
class RoleResponse {
  int id;
  String name;
  bool isForApp;
  String description;

  RoleResponse({
    this.id,
    this.name,
    this.isForApp,
    this.description,
  });

  factory RoleResponse.fromJson(dynamic json) {
    return RoleResponse(
        id: json['id'] != null ? json['id'] : 0,
        name: json['name'] != null ? json['name'] : "",
        isForApp: json['isForApp'],
        description: json['description'] != null ? json['description'] : "");
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'isForApp': isForApp,
        'description': description
      };
}
