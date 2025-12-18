import 'package:mi_pichanga/app/ui/view/new_password/new_password.view.dart';
import 'package:mi_pichanga/data/rr/request/change_password.request.dart';
import 'package:mi_pichanga/domain/repository/user.repository.dart';

class NewPasswordPresenter {
  UserRepository userRepository;
  NewPasswordView view;

  NewPasswordPresenter({this.userRepository});

  changePassword(String newPassword, int userId) {
    view.showLoading();

    var changePasswordRequest = ChangePasswordRequest(newPassword: newPassword);

    userRepository.changePassword(
        changePasswordRequest,
        userId,
        () => {view.hideLoading(), view.onSuccessChangePassword()},
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)});
  }
}
