import 'dart:io';

import 'package:mi_pichanga/app/utils/api_constants.dart';
import 'package:mi_pichanga/data/restbase.dart';
import 'package:mi_pichanga/data/rr/request/base.request.dart';
import 'package:mi_pichanga/data/rr/request/update.request.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/customer.response.dart';
import 'package:mi_pichanga/domain/usecase/customer.usecase.dart';

class CustomerRepository implements CustomerUseCase {
  @override
  register(BaseRequest registerRequest, Function(CustomerResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.post(
        registerRequest,
        ApiConstants.customer,
        (response) =>
            onSuccess(CustomerResponse.fromJson(response)),
        (baseException) => onError(baseException));
  }

  @override
  resetNotifications(
      int id, Function() onSuccess, Function(BaseException) onError) {
    HttpResponse.patch202(
        null,
        ApiConstants.resetNotifications(id),
        () => onSuccess(),
        (baseException) => onError(baseException),
        "Error al leer notificationes");
  }

  @override
  update(UpdateRequest updateRequest, Function(CustomerResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.put(
        updateRequest,
        ApiConstants.customer,
        (response) =>
            onSuccess(CustomerResponse.fromJson(response)),
        (baseException) => onError(baseException));
  }

  @override
  findCustomerById(int id, Function(CustomerResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.get(
        ApiConstants.findCustomerById(id),
        (response) => onSuccess(CustomerResponse.fromJson(response)),
        () => null,
        (baseException) => onError(baseException));
  }
}
