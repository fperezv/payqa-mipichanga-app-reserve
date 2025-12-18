import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/user.response.dart';

@JsonSerializable(nullable: true)
class CustomerResponse {
  int id;
  String name;
  String lastName;
  int createDate;
  int documentType;
  String documentNumber;
  String mobilePhone;
  int updateDate;
  int bornDate;
  String gender;
  UserResponse user;

  CustomerResponse(
      {this.id,
      this.name,
      this.lastName,
      this.createDate,
      this.documentType,
      this.documentNumber,
      this.mobilePhone,
      this.updateDate,
      this.bornDate,
      this.gender,
      this.user});

  factory CustomerResponse.fromJson(dynamic json) {
    return CustomerResponse(
        id: json['id'] != null ? json['id'] : 0,
        name: json['name'] != null ? json['name'] : "",
        lastName: json['lastName'] != null ? json['lastName'] : "",
        createDate: json['createDate'] != null ? json['createDate'] : 0,
        documentType: json['documentType'],
        documentNumber:
            json['documentNumber'] != null ? json['documentNumber'] : "",
        mobilePhone: json['mobilePhone'] != null ? json['mobilePhone'] : "",
        updateDate: json['updateDate'] != null ? json['updateDate'] : 0,
        gender: json['gender'] != null ? json['gender'] : "",
        bornDate: json['bornDate'],
        user:
            json['user'] != null ? UserResponse.fromJson(json['user']) : null);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'lastName': lastName,
        'createDate': createDate,
        'documentType': documentType,
        'documentNumber': documentNumber,
        'mobilePhone': mobilePhone,
        'updateDate': updateDate,
        'gender': gender,
        'bornDate': bornDate,
        'user': UserResponse(
                active: user.active,
                roles: user.roles,
                id: user.id,
                password: user.password,
                code: user.code,
                email: user.email,
                name: user.name)
            .toJson()
      };
}
