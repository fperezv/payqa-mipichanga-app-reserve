import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/district.response.dart';

@JsonSerializable(nullable: true)
class LocationResponse {

  int id;
  String name;
  String address;
  int createDate;
  bool active;
  DistrictResponse district;
  double latitude;
  double longitude;
  int updateDate;
  int publicationDate;

  LocationResponse({ this.id, this.name, this.address, this.createDate, this.active, this.district, this
  .latitude, this.longitude, this.updateDate, this.publicationDate});

  factory LocationResponse.fromJson(dynamic json) {
    return LocationResponse(
      id: json['id'] != null ? json['id'] : 0,
      name: json['name'] != null ? json['name'] : "",
      address: json['address'] != null ? json['address'] : "",
      createDate: json['createDate'] != null ? json['createDate'] : 0,
      active: json['active'] != null ? json['active'] : false,
      district: json['district'] != null ? DistrictResponse.fromJson(json['district']) : null,
      latitude: json['latitude'] != null ? json['latitude'] : 0.0,
      longitude: json['longitude'] != null ? json['longitude'] : 0.0,
      updateDate: json['updateDate'] != null ? json['updateDate'] : 0,
      publicationDate: json['publicationDate'] != null ? json['publicationDate'] : 0
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'address': address,
    'createDate': createDate,
    'active': active,
    'district': district.toJson(),
    'latitude': latitude,
    'longitude': longitude,
    'updateDate': updateDate,
    'publicationDate': publicationDate
  };

  static String encode(List<LocationResponse> locations) => json.encode(
    locations.map((e) => e.toJson()).toList()
  );

  static List<LocationResponse> decode(String locations) =>
      (json.decode(locations) as List<dynamic>).map((e) => LocationResponse.fromJson(e)).toList();

}