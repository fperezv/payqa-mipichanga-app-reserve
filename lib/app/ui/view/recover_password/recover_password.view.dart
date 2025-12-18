import 'package:mi_pichanga/app/ui/view/base/default.view.dart';
import 'package:mi_pichanga/data/rr/response/user.response.dart';

abstract class RecoverPasswordView extends DefaultView {
  onSuccessRecover(UserResponse userResponse);
}
