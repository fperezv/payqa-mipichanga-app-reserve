import 'package:mi_pichanga/app/ui/view/base/default.view.dart';
import 'package:mi_pichanga/data/rr/response/customer.response.dart';

abstract class UpdateProfileDialogView implements DefaultView {

  onUpdateCustomer(CustomerResponse customerResponse);

}