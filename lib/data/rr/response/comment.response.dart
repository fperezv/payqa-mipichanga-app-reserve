import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/customer.response.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';
import 'package:mi_pichanga/data/rr/response/reserve.response.dart';

@JsonSerializable(nullable: true)
class CommentResponse {
  int id;
  String description;
  CustomerResponse customer;
  FieldResponse field;
  ReserveResponse reserve;
  bool edited;
  int createDate;
  int updateDate;

  CommentResponse(
      {this.id,
      this.field,
      this.description,
      this.reserve,
      this.createDate,
      this.customer,
      this.edited,
      this.updateDate});

  factory CommentResponse.fromJson(dynamic json) {
    return CommentResponse(
      id: json['id'] != null ? json['id'] : 0,
      field:
          json['field'] != null ? FieldResponse.fromJson(json['field']) : null,
      description: json['description'] != null ? json['description'] : "",
      reserve: json['reserve'] != null
          ? ReserveResponse.fromJson(json['reserve'])
          : null,
      customer: json['customer'] != null
          ? CustomerResponse.fromJson(json['customer'])
          : null,
      edited: json['edited'] != null ? json['edited'] : false,
      createDate: json['createDate'] != null ? json['createDate'] : 0,
      updateDate: json['updateDate'] != null ? json['updateDate'] : 0,
    );
  }
}
