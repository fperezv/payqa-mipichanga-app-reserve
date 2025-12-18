import 'package:mi_pichanga/app/ui/view/base/default.view.dart';
import 'package:mi_pichanga/data/rr/response/prepare_payment.response.dart';
import 'package:mi_pichanga/data/rr/response/reserve.response.dart';

abstract class ReserveDialogView extends DefaultView {
  onPaymentPrepared(PreparePaymentResponse credentials);

  onSuccessCancel(ReserveResponse reserve);

  showLoadingCancelReserve();

  hideLoadingCancelReserve();
}
