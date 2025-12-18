import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/reserve.response.dart';

@JsonSerializable(nullable: true)
class PageReserveResponse {

  List<ReserveResponse> items;
  int itemsCount;
  int total;

  PageReserveResponse({ this.itemsCount, this.items, this.total });

  factory PageReserveResponse.fromJson(dynamic json) {

    var reserveList = json['items'] as List;
    List<ReserveResponse> items = reserveList.map((item) => ReserveResponse.fromJson(item)).toList();

    return PageReserveResponse(
      total: json['total'],
      itemsCount: json['itemsCount'],
      items: json['items'] != null ? items : []
    );
  }

}