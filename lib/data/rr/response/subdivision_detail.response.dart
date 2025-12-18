import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/division.response.dart';
import 'package:mi_pichanga/data/rr/response/subdivision.response.dart';

@JsonSerializable(nullable: true)
class SubdivisionDetailResponse {
  int id;
  SubdivisionResponse subDivision;
  int fieldId;
  DivisionResponse division;

  SubdivisionDetailResponse(
      {this.fieldId, this.id, this.division, this.subDivision});

  factory SubdivisionDetailResponse.fromJson(dynamic json) {

    return SubdivisionDetailResponse(
      id: json['id'] != null ? json['id'] : 0,
      subDivision: json['subDivision'] != null
          ? SubdivisionResponse.fromJson(json['subDivision'])
          : null,
      fieldId: json['fieldId'] != null ? json['fieldId'] : 0,
      division: json['division'] != null
          ? DivisionResponse.fromJson(json['division'])
          : null
    );
  }
}
