import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/division.response.dart';
import 'package:mi_pichanga/data/rr/response/extras.response.dart';
import 'package:mi_pichanga/data/rr/response/location.response.dart';
import 'package:mi_pichanga/data/rr/response/material.response.dart';
import 'package:mi_pichanga/data/rr/response/schedule.response.dart';

@JsonSerializable(nullable: true)
class FieldResponse {
  int id;
  LocationResponse location;
  DivisionResponse division;
  MaterialResponse material;
  int number;
  String photo;
  String name;
  double pricePerHour;
  int createDate;
  int updateDate;
  List<ExtrasResponse> extras;
  String nightStartHour;
  double nightPricePerHour;
  List<ScheduleResponse> schedule;
  double rating;
  bool favorite;
  List subDivisions;

  FieldResponse({this.id,
    this.name,
    this.number,
    this.createDate,
    this.division,
    this.extras,
    this.location,
    this.material,
    this.pricePerHour,
    this.updateDate,
    this.nightPricePerHour,
    this.nightStartHour,
    this.schedule,
    this.photo,
    this.favorite,
    this.rating});

  factory FieldResponse.fromJson(dynamic json) {

    var extrasList = json['extras'] as List;
    List<ExtrasResponse> extraItems = extrasList.map((item) => ExtrasResponse.fromJson(item)).toList();

    var scheduleList = json['schedule'] as List;
    List<ScheduleResponse> scheduleItems = scheduleList.map((item) => ScheduleResponse.fromJson(item)).toList();

    return FieldResponse(
        id: json['id'] != null ? json['id'] : 0,
        name: json['name'] != null ? json['name'] : "",
        number: json['number'] != null ? json['number'] : 0,
        createDate: json['createDate'] != null ? json['createDate'] : 0,
        pricePerHour: json['pricePerHour'] != null ? json['pricePerHour'] : 0.0,
        updateDate: json['updateDate'] != null ? json['updateDate'] : 0,
        location: json['location'] != null
            ? LocationResponse.fromJson(json['location'])
            : null,
        division: json['division'] != null
            ? DivisionResponse.fromJson(json['division'])
            : null,
        material: json['material'] != null
            ? MaterialResponse.fromJson(json['material'])
            : null,
        extras: extraItems != null ? extraItems : [],
        rating: json['rating'] != null ? json['rating'] : 0.0,
        nightPricePerHour:
        json['nightPricePerHour'] != null ? json['nightPricePerHour'] : 0.0,
        nightStartHour:
        json['nightStartHour'] != null ? json['nightStartHour'] : "",
        schedule: scheduleItems != null ? scheduleItems : [],
        photo: json['photo'] != null ? json['photo'] : null,
        favorite: json['favorite'] != null ? json['favorite'] : false);
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "number": number,
      "createDate": createDate,
      "pricePerHour": pricePerHour,
      "updateDate": updateDate,
      "location": location,
      "division": division,
      "material": material,
      "extras": [],
      "rating": rating,
      "nightPricePerHour": nightPricePerHour,
      "nightStartHour": nightStartHour,
      "schedule": [],
      "photo": photo,
      "favorite": favorite
    };
  }

}