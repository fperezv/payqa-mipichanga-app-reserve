import 'package:mi_pichanga/app/utils/api_constants.dart';
import 'package:mi_pichanga/data/restbase.dart';
import 'package:mi_pichanga/data/rr/request/cancel_reserve.request.dart';
import 'package:mi_pichanga/data/rr/request/paginate.request.dart';
import 'package:mi_pichanga/data/rr/request/prepare_payment.request.dart';
import 'package:mi_pichanga/data/rr/request/register_reserve.request.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/data_reserve.response.dart';
import 'package:mi_pichanga/data/rr/response/page_reserve.response.dart';
import 'package:mi_pichanga/data/rr/response/prepare_payment.response.dart';
import 'package:mi_pichanga/data/rr/response/reserve.response.dart';
import 'package:mi_pichanga/domain/usecase/reserve.usecase.dart';

class ReserveRepository implements ReserveUseCase {
  @override
  listReservesByCustomer(
      int customerId,
      Function(DataReserveResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.get(
        ApiConstants.listReserveByCustomer(customerId),
        (response) => onSuccess(DataReserveResponse.fromJson(response)),
            () => null,
        (baseException) => onError(baseException));
  }

  @override
  listPaginate(
      PaginateRequest paginateRequest,
      Function(PageReserveResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.post(
        paginateRequest,
        ApiConstants.paginateReserves,
        (baseResponse) =>
            onSuccess(PageReserveResponse.fromJson(baseResponse)),
        (baseException) => onError(baseException));
  }

  @override
  cancel(CancelReserveRequest cancelReserveRequest,
      Function(ReserveResponse) onSuccess, Function(BaseException) onError) {
    HttpResponse.post(
        cancelReserveRequest,
        ApiConstants.cancel,
        (baseResponse) =>
            onSuccess(ReserveResponse.fromJson(baseResponse)),
        (baseException) => onError(baseException));
  }

  @override
  register(RegisterReserveRequest registerReserveRequest,
      Function(ReserveResponse) onSuccess, Function(BaseException) onError) {
    HttpResponse.post(
        registerReserveRequest,
        ApiConstants.registerReserve,
        (response) =>
            onSuccess(ReserveResponse.fromJson(response)),
        (baseException) => onError(baseException));
  }

  @override
  prepare(
      PreparePaymentRequest preparePaymentRequest,
      Function(PreparePaymentResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.post(
        preparePaymentRequest,
        ApiConstants.preparePayment,
        (response) =>
            onSuccess(PreparePaymentResponse.fromJson(response)),
        (baseException) => onError(baseException));
  }
}
