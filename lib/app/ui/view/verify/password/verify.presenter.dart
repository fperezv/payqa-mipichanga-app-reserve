import 'package:mi_pichanga/app/ui/view/verify/password/verify.view.dart';
import 'package:mi_pichanga/domain/repository/user.repository.dart';

class VerifyPresenter {
  UserRepository userRepository;
  VerifyView view;

  VerifyPresenter({this.userRepository});

  checkAuthorizerCode(String code, int id) async {
    view.showVerifyLoading();

    userRepository.checkAuthorizerCode(
        code,
        id,
        () => {view.hideLoading(), view.onSuccessVerify()},
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)});
  }
}
