import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/location.response.dart';

@JsonSerializable(nullable: true)
class DataLocationResponse {

  int count;
  bool empty;
  List<LocationResponse> items;
  bool notEmpty;

  DataLocationResponse({ this.count, this.empty, this.items, this.notEmpty });

  factory DataLocationResponse.fromJson(dynamic json) {

    var fieldList = json['items'] as List;
    List<LocationResponse> items = fieldList.map((item) => LocationResponse.fromJson(item)).toList();

    return DataLocationResponse(
      count: json['count'],
      empty: json['empty'],
      items: items != null ? items : [],
      notEmpty: json['notEmpty'],
    );
  }

}
