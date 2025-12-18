import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(nullable: true)
class CouponResponse {

  int id;
  String code;
  String name;
  double amount;
  double percentage;
  String startDate;
  String endDate;
  int locationId;
  int fieldId;
  int status;

  CouponResponse({this.id,
    this.code,
    this.name,
    this.amount,
    this.percentage,
    this.startDate,
    this.endDate,
    this.locationId,
    this.fieldId,
    this.status});

  factory CouponResponse.fromJson(dynamic json) {
    return CouponResponse(
        id: json['id'],
        fieldId: json['fieldId'],
        name: json['name'],
        amount: json['amount'],
        code: json['code'],
        endDate: json['endDate'],
        locationId: json['locationId'],
        percentage: json['percentage'],
        startDate: json['startDate'],
        status: json['status']
    );
  }

}