import 'package:mi_pichanga/data/rr/request/base.request.dart';
import 'package:mi_pichanga/data/rr/request/update.request.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/customer.response.dart';

abstract class CustomerUseCase {
  register(BaseRequest registerRequest, Function(CustomerResponse) onSuccess,
      Function(BaseException) onError);

  resetNotifications(
      int id, Function() onSuccess, Function(BaseException) onError);

  update(UpdateRequest updateRequest, Function(CustomerResponse) onSuccess,
      Function(BaseException) onError);

  findCustomerById(int id, Function(CustomerResponse) onSuccess,
      Function(BaseException) onError);
}
