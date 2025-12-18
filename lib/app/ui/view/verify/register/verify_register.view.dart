import 'package:mi_pichanga/app/ui/view/base/default.view.dart';

abstract class VerifyRegisterView extends DefaultView {
  onSuccessRegisterWithCode();

  onSuccessRequestCode();

  showVerifyLoading();

  hideVerifyLoading();
}
