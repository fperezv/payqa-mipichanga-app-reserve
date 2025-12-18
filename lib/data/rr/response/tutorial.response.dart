import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/content.response.dart';

@JsonSerializable(nullable: true)
class TutorialResponse {

  ContentResponse content;
  int createDate;
  int id;
  int position;

  TutorialResponse({this.content, this.createDate, this.id, this.position});

  factory TutorialResponse.fromJson(dynamic json) {
    return TutorialResponse(
        position: json['position'],
        createDate: json['createDate'],
        id: json['id'] != null ? json['id'] : 0,
        content: json['content'] != null ? ContentResponse.fromJson(json['content']) : null);
  }

  Map<String, dynamic> toJson() {
    return {
      "position": position,
      "createDate": createDate,
      "id": id,
      "content": content
    };
  }

}
