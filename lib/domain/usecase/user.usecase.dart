import 'package:mi_pichanga/data/rr/request/base.request.dart';
import 'package:mi_pichanga/data/rr/request/change_password.request.dart';
import 'package:mi_pichanga/data/rr/request/register_location.request.dart';
import 'package:mi_pichanga/data/rr/request/social_login.request.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/customer.response.dart';
import 'package:mi_pichanga/data/rr/response/user.response.dart';

abstract class UserUseCase {
  login(BaseRequest loginRequest, Function(UserResponse) onSuccess,
      Function(BaseException) onError);

  socialLogin(String social, SocialLoginRequest socialLoginRequest,
      Function(UserResponse) onSuccess, Function(BaseException) onError);

  requestPassword(String email, Function(UserResponse) onSuccess,
      Function(BaseException) onError);

  findCustomerById(int customerId, Function(CustomerResponse) onSuccess,
      Function(BaseException) onError, Function() onNotContent);

  checkAuthorizerCode(String code, int id, Function() onSuccess,
      Function(BaseException) onError);

  changePassword(ChangePasswordRequest changePasswordRequest, int id,
      Function() onSuccess, Function(BaseException) onError);

  validate(String code, int id, Function() onSuccess,
      Function(BaseException) onError);

  requestCode(int id, Function() onSuccess, Function(BaseException) onError);

  updateTokenFirebase(int id, String token, Function() onSuccess, Function(BaseException) onError);

  registerLocation(RegisterLocationRequest registerLocationRequest, Function() onSuccess, Function(BaseException) onError);

  findById(int id, Function() onSuccess, Function() noContent,
      Function(BaseException) onError);

}
