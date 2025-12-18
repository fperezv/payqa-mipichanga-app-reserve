import 'package:mi_pichanga/app/model/mapper/base/base.mapper.dart';
import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/data/rr/response/user.response.dart';

class UserModelMapper implements MapperModel<UserModel, UserResponse> {
  @override
  UserModel map(UserResponse response) {
    return UserModel(
        id: response.id,
        name: response.name,
        email: response.email,
        code: response.code,
        password: response.password);
  }

  @override
  UserResponse reverseMap(UserModel model) {
    return UserResponse(
        id: model.id,
        name: model.name,
        email: model.email,
        code: model.code,
        password: model.password);
  }

  @override
  List<UserModel> mapList(List<UserResponse> responseList) {}

  @override
  List<UserResponse> reverseMapList(List<UserModel> modelList) {}
}
