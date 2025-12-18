import 'package:mi_pichanga/app/ui/view/base/default.view.dart';
import 'package:mi_pichanga/data/rr/response/reserve.response.dart';

abstract class MyReservesView extends DefaultView {
  onMyReserveList(List<ReserveResponse> reserveList);

  onSuccessCancel(ReserveResponse reserve);
}
