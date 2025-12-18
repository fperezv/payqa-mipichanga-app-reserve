import 'package:mi_pichanga/app/ui/view/verify/register/verify_register.view.dart';
import 'package:mi_pichanga/domain/repository/user.repository.dart';

class VerifyRegisterPresenter {
  UserRepository userRepository;
  VerifyRegisterView view;

  VerifyRegisterPresenter({this.userRepository});

  validateCode(String code, int id) {
    view.showVerifyLoading();

    userRepository.validate(
        code,
        id,
        () => {view.hideVerifyLoading(), view.onSuccessRegisterWithCode()},
        (baseException) =>
            {view.hideVerifyLoading(), view.onError(baseException.message)});
  }

  requestCode(int id) {
    view.showLoading();

    userRepository.requestCode(
        id,
        () => {view.hideLoading(), view.onSuccessRequestCode()},
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)});
  }
}
