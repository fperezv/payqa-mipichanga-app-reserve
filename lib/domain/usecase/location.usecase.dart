import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/data_location.response.dart';

abstract class LocationUseCase {
  listByLocation(double latitude, double longitude, int ratio, Function(DataLocationResponse) onSuccess,
      Function(BaseException) onError);

  listAll(Function(dynamic) onSuccess,
      Function(BaseException) onError);
}
