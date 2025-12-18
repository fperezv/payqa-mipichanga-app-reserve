import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/tutorial.response.dart';

@JsonSerializable(nullable: true)
class DataTutorialResponse {

  int count;
  bool empty;
  List<TutorialResponse> items;
  bool notEmpty;

  DataTutorialResponse({ this.count, this.empty, this.items, this.notEmpty });

  factory DataTutorialResponse.fromJson(dynamic json) {

    var tutorialList = json['items'] as List;
    List<TutorialResponse> items = tutorialList.map((item) => TutorialResponse.fromJson(item)).toList();

    return DataTutorialResponse(
      count: json['count'],
      empty: json['empty'],
      items: items != null ? items : [],
      notEmpty: json['notEmpty'],
    );
  }

}