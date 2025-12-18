import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/subdivision_detail.response.dart';

@JsonSerializable(nullable: true)
class SubdivisionResponse {
  int fieldId;
  String code;
  List<SubdivisionDetailResponse> detail;

  SubdivisionResponse(
      {this.fieldId, this.code, this.detail});

  factory SubdivisionResponse.fromJson(dynamic json) {

    var detailList = [];

    if (json['detail'] != null) {
      final detail = json['detail'] as List;
      detailList = detail.map((item) => SubdivisionDetailResponse.fromJson(item)).toList();
    }

    return SubdivisionResponse(
      code: json['code'] != null ? json['code'] : "",
      fieldId: json['fieldId'] != null ? json['fieldId'] : "",
      detail: detailList,
    );
  }
}
