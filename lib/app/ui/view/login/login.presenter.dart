import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:mi_pichanga/app/model/mapper/user.model.mapper.dart';
import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/app/ui/view/login/login.view.dart';
import 'package:mi_pichanga/data/rr/request/login.request.dart';
import 'package:mi_pichanga/data/rr/request/social_login.request.dart';
import 'package:mi_pichanga/domain/repository/user.repository.dart';

class LoginPresenter {
  UserRepository userRepository;
  UserModelMapper userModelMapper;
  LoginView view;

  LoginPresenter({this.userRepository, this.userModelMapper});

  login(String email, String password) {
    final loginRequest = LoginRequest(email: email, password: password);

    view.showLoading();

    userRepository.login(
        loginRequest,
        (userResponse) => {
              view.hideLoading(),
          updateFirebaseToken(userResponse.id),
              customerById(
                  userResponse.id, userResponse.email, userResponse.socialName),
              view.onSuccessLogin()
            },
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)});
  }

  customerById(int id, String email, String social) {
    userRepository.findCustomerById(
        id,
        (customerResponse) => {
              saveUser(UserModel(
                  idCustomer: customerResponse.id,
                  code: customerResponse.user.code,
                  password: customerResponse.user.password,
                  email: email,
                  name: customerResponse.name,
                  id: customerResponse.user.id,
                  socialName: social,
                  lastName: customerResponse.lastName,
                  documentNumber: customerResponse.documentNumber,
                  bornDate: customerResponse.bornDate,
                  gender: customerResponse.gender,
                  phone: customerResponse.mobilePhone,
                  documentType: customerResponse.documentType))
            },
        (baseException) => {view.onError(baseException.message)},
        () => {
          view.onCustomerNotFound()
        });
  }

  updateFirebaseToken(int id) {
    FirebaseMessaging.instance.getToken().then((token) {
      userRepository.updateTokenFirebase(
          id,
          token,
          () => print("Token guardado con éxito"),
          (baseException) =>
              {view.onError(baseException.message)});
    });
  }

  socialLogin(String id, String email, String social, String name) {
    final socialLoginRequest =
        SocialLoginRequest(id: id, email: email, name: name);

    view.showLoading();

    userRepository.socialLogin(
        social,
        socialLoginRequest,
        (userResponse) => {
              view.hideLoading(),
              updateFirebaseToken(userResponse.id),
              customerById(
                  userResponse.id, userResponse.email, userResponse.socialName),
              view.onSuccessLoginSocial()
            },
        (error) => {view.hideLoading(), view.onError(error.message)});
  }

  saveUser(UserModel userModel) async {
    await UserModel.newUser(userModel);
  }
}
