import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(nullable: true)
class ContentResponse {
  bool active;
  int createDate;
  int id;
  String path;

  ContentResponse({this.active, this.createDate, this.id, this.path});

  factory ContentResponse.fromJson(dynamic json) {
    return ContentResponse(
        active: json['active'],
        createDate: json['createDate'],
        id: json['id'],
        path: json['path']);
  }

}
