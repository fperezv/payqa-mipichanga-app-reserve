import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/reserve.response.dart';

@JsonSerializable(nullable: true)
class DataReserveResponse {

  int total;
  List<ReserveResponse> items;
  int itemsCount;

  DataReserveResponse({ this.itemsCount, this.items, this.total });

  factory DataReserveResponse.fromJson(dynamic json) {

    var reserveList = json['items'] as List;
    List<ReserveResponse> items = reserveList.map((item) => ReserveResponse.fromJson(item)).toList();

    return DataReserveResponse(
      itemsCount: json['itemsCount'],
      items: items != null ? items : [],
      total: json['total'],
    );
  }

}