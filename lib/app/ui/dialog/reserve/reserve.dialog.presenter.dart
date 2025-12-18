import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/app/ui/dialog/reserve/reserve.dialog.view.dart';
import 'package:mi_pichanga/data/rr/request/cancel_reserve.request.dart';
import 'package:mi_pichanga/data/rr/request/prepare_payment.request.dart';
import 'package:mi_pichanga/domain/repository/reserve.repository.dart';

class ReserveDialogPresenter {
  ReserveDialogView view;
  ReserveRepository reserveRepository;

  ReserveDialogPresenter({this.reserveRepository});

  preparePayment(int reserveId, int customerId) {
    final preparePaymentRequest =
        PreparePaymentRequest(reserveId: reserveId, customerId: customerId);

    reserveRepository.prepare(
        preparePaymentRequest,
        (credentials) =>
            {view.hideLoading(), view.onPaymentPrepared(credentials)},
        (exception) => {view.hideLoading(), view.onError(exception.message)});
  }

  cancelReserve(int reserveId) async {
    view.showLoadingCancelReserve();

    var cancelReserveRequest =
    CancelReserveRequest(reserveId: reserveId, userId: await getId());

    reserveRepository.cancel(
        cancelReserveRequest,
            (reserveResponse) =>
        {view.hideLoadingCancelReserve(), view.onSuccessCancel(reserveResponse)},
            (baseException) =>
        {view.hideLoadingCancelReserve(), view.onError(baseException.message)});
  }

  Future<int> getId() async {
    var id = await UserModel.getCurrentCustomerId();
    return id;
  }

}
