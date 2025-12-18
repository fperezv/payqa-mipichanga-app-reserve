import 'package:mi_pichanga/app/ui/view/base/default.view.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';

abstract class ReserveView extends DefaultView {
  onAvailableHours(List<String> hours);

  onAvailable(List<FieldResponse> fieldResponse);

  showLoadingAvailableFields();

  hideLoadingAvailableFields();
}
