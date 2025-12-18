import 'dart:io';

import 'package:mi_pichanga/app/utils/api_constants.dart';
import 'package:mi_pichanga/data/restbase.dart';
import 'package:mi_pichanga/data/rr/request/base.request.dart';
import 'package:mi_pichanga/data/rr/request/change_password.request.dart';
import 'package:mi_pichanga/data/rr/request/register_location.request.dart';
import 'package:mi_pichanga/data/rr/request/social_login.request.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/customer.response.dart';
import 'package:mi_pichanga/data/rr/response/user.response.dart';
import 'package:mi_pichanga/domain/usecase/user.usecase.dart';

import '../../data/rr/response/base/base.exception.dart';

class UserRepository implements UserUseCase {
  @override
  login(BaseRequest loginRequest, Function(UserResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.post(
        loginRequest,
        ApiConstants.securityLogin,
        (response) => onSuccess(UserResponse.fromJson(response)),
        (exception) => onError(exception));
  }

  @override
  socialLogin(String social, SocialLoginRequest socialLoginRequest,
      Function(UserResponse) onSuccess, Function(BaseException) onError) {
    HttpResponse.post(
        socialLoginRequest,
        ApiConstants.securityLoginSocial(social),
        (userResponse) => onSuccess(UserResponse.fromJson(userResponse)),
        (error) => onError(error));
  }

  @override
  requestPassword(String email, Function(UserResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.post202(
        null,
        ApiConstants.requestPassword(email),
        (response) =>
            {onSuccess(UserResponse.fromJson(response))},
        (baseException) => onError(baseException),
        "El correo que has ingresado no es válido.");
  }

  @override
  findCustomerById(int customerId, Function(CustomerResponse) onSuccess,
      Function(BaseException) onError, Function() onNotContent) {
    HttpResponse.get(
        ApiConstants.findCustomerById(customerId),
        (response) => onSuccess(CustomerResponse.fromJson(response)),
        () => onNotContent(),
        (baseException) => onError(baseException));
  }

  @override
  checkAuthorizerCode(String code, int id, Function() onSuccess,
      Function(BaseException) onError) {
    HttpResponse.post202(
        null,
        ApiConstants.checkAuthorizerCode(code, id),
        (status) => onSuccess(),
        (baseException) => onError(baseException),
        "Código inválido o expirado");
  }

  @override
  changePassword(ChangePasswordRequest changePasswordRequest, int id,
      Function() onSuccess, Function(BaseException) onError) {
    HttpResponse.patch202(
        changePasswordRequest,
        ApiConstants.changePassword(id),
        () => onSuccess(),
        (baseException) => onError(baseException),
        "Error al cambiar de contraseña");
  }

  @override
  validate(String code, int id, Function() onSuccess,
      Function(BaseException) onError) {
    HttpResponse.patch202(
        null,
        ApiConstants.validate(code, id),
        () => onSuccess(),
        (baseException) => onError(baseException),
        "Error al validar el código para registrarte, inténtalo de nuevo");
  }

  @override
  requestCode(int id, Function() onSuccess, Function(BaseException) onError) {
    HttpResponse.post202(
        null,
        ApiConstants.requestCode(id),
        (status) => onSuccess(),
        (baseException) => onError(baseException),
        "Error al reenviar el código.");
  }

  @override
  updateTokenFirebase(int id, String token, Function() onSuccess,
      Function(BaseException p1) onError) {
    HttpResponse.patch202(
        null,
        ApiConstants.updateFirebaseToken(token, id),
        () => onSuccess(),
        (baseException) => onError(baseException),
        "Error al actualizar FirebaseToken");
  }

  @override
  registerLocation(RegisterLocationRequest registerLocationRequest,
      Function() onSuccess, Function(BaseException p1) onError) {
    HttpResponse.post202(
        registerLocationRequest,
        ApiConstants.registerLocation,
        (status) => onSuccess(),
        (baseException) => onError(baseException),
        "Error al enviar la localización.");
  }

  @override
  findById(int id, Function() onSuccess, Function() noContent,
      Function(BaseException) onError) {
    HttpResponse.get(ApiConstants.userFindById(id), (_) => null,
        () => noContent(), (baseException) => onError(baseException));
  }
}
