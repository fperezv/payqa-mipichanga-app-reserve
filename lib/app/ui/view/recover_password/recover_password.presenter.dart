import 'package:mi_pichanga/app/ui/view/recover_password/recover_password.view.dart';
import 'package:mi_pichanga/domain/repository/user.repository.dart';

class RecoverPasswordPresenter {
  UserRepository userRepository;
  RecoverPasswordView view;

  RecoverPasswordPresenter({this.userRepository});

  requestPassword(String email) {
    view.showLoading();

    userRepository.requestPassword(
        email,
        (userResponse) =>
            {view.hideLoading(), view.onSuccessRecover(userResponse)},
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)});
  }
}
