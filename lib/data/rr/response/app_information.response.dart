import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(nullable: true)
class AppInformationResponse {
  String affiliate;
  String cancel;
  String contact;
  String politic;
  String terms;

  AppInformationResponse(
      {this.affiliate, this.cancel, this.contact, this.politic, this.terms});

  factory AppInformationResponse.fromJson(dynamic json) {
    return AppInformationResponse(
        affiliate: json['affiliate'],
        cancel: json['cancel'],
        contact: json['contact'],
        politic: json['politic'],
        terms: json['terms']);
  }

  Map<String, dynamic> toJson() => {
        'affiliate': affiliate,
        'cancel': cancel,
        'contact': contact,
        'politic': politic,
        'terms': terms
      };
}
