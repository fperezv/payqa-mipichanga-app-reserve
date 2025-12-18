import 'package:mi_pichanga/app/ui/view/base/default.view.dart';
import 'package:mi_pichanga/data/rr/response/customer.response.dart';

abstract class ProfileView extends DefaultView {
  onCustomerInfo(CustomerResponse customerInfo);

  onUpdateCustomer(CustomerResponse customerResponse);
}
