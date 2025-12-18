import 'package:mi_pichanga/app/ui/view/base/default.view.dart';

abstract class SelectDateView extends DefaultView {
  onAvailableHours(List<String> hours);

  onAvailableHoursByField(List<String> hours);
}
