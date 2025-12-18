import 'package:mi_pichanga/app/utils/api_constants.dart';
import 'package:mi_pichanga/data/restbase.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/data_location.response.dart';
import 'package:mi_pichanga/domain/usecase/location.usecase.dart';

class LocationRepository implements LocationUseCase {
  @override
  listByLocation(
      double latitude,
      double longitude,
      int ratio,
      Function(DataLocationResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.get(ApiConstants.listByLocation(latitude, longitude, ratio),
        (r) => onSuccess(DataLocationResponse.fromJson(r)), () => null, (e) => onError(e));
  }

  @override
  listAll(Function(DataLocationResponse p1) onSuccess, Function(BaseException p1) onError) {
    HttpResponse.get(ApiConstants.listAllLocations,
            (r) => onSuccess(DataLocationResponse.fromJson(r)), () => null, (e) => onError(e));
  }
}
