import 'package:mi_pichanga/data/rr/response/customer.response.dart';
import 'package:mi_pichanga/data/rr/response/detail_reserve.response.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/rating.response.dart';

@JsonSerializable(nullable: true)
class ReserveResponse {

  int createDate;
  CustomerResponse customer;
  String date; // yyyy-MM-dd
  List<DetailReserveResponse> detail;
  FieldResponse field;
  String hour;
  int id;
  double price;
  RatingResponse rating;
  int status;
  bool rated;

  ReserveResponse(
      {this.id,
      this.date,
      this.hour,
        this.detail,
      this.customer,
      this.field,
      this.status,
      this.createDate,
      this.rating,
      this.price,
      this.rated});

  factory ReserveResponse.fromJson(dynamic json) {

    var detailList = json['detail'] as List;
    List<DetailReserveResponse> items = detailList.map((item) => DetailReserveResponse.fromJson(item)).toList();

    return ReserveResponse(
        id: json['id'] != null ? json['id'] : 0,
        createDate: json['createDate'] != null ? json['createDate'] : 0,
        status: json['status'] != null ? json['status'] : 0,
        customer: json['customer'] != null ? CustomerResponse.fromJson(json['customer']) : null,
        date: json['date'] != null ? json['date'] : "",
        detail: items != null ? items : [],
        field: json['field'] != null ? FieldResponse.fromJson(json['field']) : null,
        rating: json['rating'] != null ? RatingResponse.fromJson(json['rating']) : null,
        hour: json['hour'] != null ? json['hour'] : "",
        rated: json['rated'],
        price: json['price'] != null ? json['price'] : 0.0
    );
  }
}