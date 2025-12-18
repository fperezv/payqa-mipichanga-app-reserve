import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/role.response.dart';

@JsonSerializable(nullable: true)
class UserResponse {
  int id;
  String code;
  String password;
  String email;
  String name;
  String mobilePhone;
  int documentType;
  String documentNumber;
  bool isValid;
  bool active;
  List roles;
  String socialName;

  UserResponse(
      {this.id,
      this.code,
      this.password,
      this.email,
      this.name,
      this.mobilePhone,
      this.documentType,
      this.documentNumber,
      this.isValid,
      this.active,
      this.roles,
      this.socialName});

  factory UserResponse.fromJson(dynamic json) {

    var roleList = json['roles'] as List;
    List<RoleResponse> roles = roleList.map((item) => RoleResponse.fromJson(item)).toList();

    return UserResponse(
        id: json['id'] != null ? json['id'] : 0,
        code: json['code'] != null ? json['code'] : "",
        password: json['password'] != null ? json['password'] : "",
        email: json['email'] != null ? json['email'] : "",
        name: json['name'] != null ? json['name'] : "",
        mobilePhone: json['mobilePhone'] != null ? json['mobilePhone'] : "",
        documentType: json['documentType'] != null ? json['documentType'] : 0,
        documentNumber: json['documentNumber'] != null ? json['documentNumber'] : "",
        isValid: json['isValid'] != null ? json['isValid'] : false,
        active: json['active'] != null ? json['active'] : false,
        socialName: json['socialName'] != null ? json['socialName'] : "",
        roles: roles != null ? roles : []);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'code': code,
        'password': password,
        'email': email,
        'name': name,
        'mobilePhone': mobilePhone,
        'documentType': documentType,
        'documentNumber': documentNumber,
        'isValid': isValid,
        'active': active,
        'roles': roles,
        'socialName': socialName
      };
}
