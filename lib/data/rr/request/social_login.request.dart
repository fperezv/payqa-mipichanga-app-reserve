import 'base.request.dart';

class SocialLoginRequest implements BaseRequest {
  String id;
  String email;
  String name;

  SocialLoginRequest({
    this.id,
    this.email,
    this.name
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "email": email,
      "name": name
    };
  }
}