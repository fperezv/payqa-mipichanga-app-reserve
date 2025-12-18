import 'package:mi_pichanga/app/ui/view/base/default.view.dart';
import 'package:mi_pichanga/data/rr/response/customer.response.dart';
import 'package:mi_pichanga/data/rr/response/tutorial.response.dart';

abstract class RegisterView extends DefaultView {
  onSuccessRegister(CustomerResponse customerResponse);

  onSuccessTutorialInfo(List<TutorialResponse> tutorialResponseList);
}
