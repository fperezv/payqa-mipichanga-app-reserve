import 'package:mi_pichanga/app/ui/view/base/default.view.dart';
import 'package:mi_pichanga/data/rr/response/reserve.response.dart';

abstract class FieldDetailByMapsView extends DefaultView {

  onSuccessReserve(ReserveResponse reserveResponse);

  isFavorite(bool favorite);

}