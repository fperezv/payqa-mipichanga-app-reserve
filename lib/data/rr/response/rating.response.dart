import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/customer.response.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';

@JsonSerializable(nullable: true)
class RatingResponse {

  int id;
  int stars;
  FieldResponse field;
  bool favorite;
  CustomerResponse customer;
  String createDate;

  RatingResponse({this.stars, this.field, this.id, this.favorite, this.createDate, this.customer});

  factory RatingResponse.fromJson(dynamic json) {
    return RatingResponse(
        stars: json['stars'],
        createDate: json['createDate'],
        id: json['id'] != null ? json['id'] : 0,
        field: FieldResponse.fromJson(json['field']),
        customer: CustomerResponse.fromJson(json['customer']),
        favorite: json['favorite']);
  }

  Map<String, dynamic> toJson() {
    return {
      "stars": stars,
      "createDate": createDate,
      "field": field,
      "customer": createDate,
      "id": id,
      "favorite": favorite
    };
  }

}