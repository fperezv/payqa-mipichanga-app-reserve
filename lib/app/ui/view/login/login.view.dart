import 'package:mi_pichanga/app/ui/view/base/default.view.dart';

abstract class LoginView extends DefaultView {
  onSuccessLogin();

  onSuccessLoginSocial();

  onCustomerInfo();

  onCustomerNotFound();
}
