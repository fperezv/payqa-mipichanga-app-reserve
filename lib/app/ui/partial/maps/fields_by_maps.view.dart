import 'package:mi_pichanga/app/ui/view/base/default.view.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';
import 'package:mi_pichanga/data/rr/response/location.response.dart';

abstract class FieldsByMapsView extends DefaultView {
  onLocationList(List<LocationResponse> locations);
  onLocationFieldList(List<FieldResponse> fields, String locationName);
}