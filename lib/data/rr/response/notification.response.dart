import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(nullable: true)
class NotificationResponse {
  bool active;
  int createDate;
  String description;
  int id;
  int publicationDate;

  NotificationResponse(
      {this.id,
      this.active,
      this.description,
      this.createDate,
      this.publicationDate});

  factory NotificationResponse.fromJson(dynamic json) {
    return NotificationResponse(
        id: json['id'] != null ? json['id'] : 0,
        active: json['active'] != null ? json['active'] : false,
        createDate: json['createDate'] != null ? json['createDate'] : "",
        description: json['description'] != null ? json['description'] : "",
        publicationDate:
            json['publicationDate']);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'active': active,
        'description': description,
        'createDate': createDate,
        'publicationDate': publicationDate
      };
}
