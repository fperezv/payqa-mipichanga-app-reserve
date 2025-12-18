import 'package:json_annotation/json_annotation.dart';
import 'field.response.dart';

@JsonSerializable(nullable: true)
class DataFieldResponse {

  int count;
  bool empty;
  List<FieldResponse> items;
  bool notEmpty;

  DataFieldResponse({ this.count, this.empty, this.items, this.notEmpty });

  factory DataFieldResponse.fromJson(dynamic json) {

    var fieldList = json['items'] as List;
    List<FieldResponse> items = fieldList.map((item) => FieldResponse.fromJson(item)).toList();

    return DataFieldResponse(
      count: json['count'],
      empty: json['empty'],
      items: items != null ? items : [],
      notEmpty: json['notEmpty'],
    );
  }

}