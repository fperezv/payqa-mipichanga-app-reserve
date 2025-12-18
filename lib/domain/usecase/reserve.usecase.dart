import 'package:mi_pichanga/data/rr/request/cancel_reserve.request.dart';
import 'package:mi_pichanga/data/rr/request/paginate.request.dart';
import 'package:mi_pichanga/data/rr/request/prepare_payment.request.dart';
import 'package:mi_pichanga/data/rr/request/register_reserve.request.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/data_reserve.response.dart';
import 'package:mi_pichanga/data/rr/response/page_reserve.response.dart';
import 'package:mi_pichanga/data/rr/response/prepare_payment.response.dart';
import 'package:mi_pichanga/data/rr/response/reserve.response.dart';

abstract class ReserveUseCase {
  listReservesByCustomer(int customerId,
      Function(DataReserveResponse) onSuccess, Function(BaseException) onError);

  listPaginate(PaginateRequest paginateRequest,
      Function(PageReserveResponse) onSuccess, Function(BaseException) onError);

  cancel(CancelReserveRequest cancelReserveRequest,
      Function(ReserveResponse) onSuccess, Function(BaseException) onError);

  register(RegisterReserveRequest registerReserveRequest,
      Function(ReserveResponse) onSuccess, Function(BaseException) onError);

  prepare(
      PreparePaymentRequest preparePaymentRequest,
      Function(PreparePaymentResponse) onSuccess,
      Function(BaseException) onError);
}
