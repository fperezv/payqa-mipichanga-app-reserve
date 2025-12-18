import 'package:mi_pichanga/app/utils/api_constants.dart';
import 'package:mi_pichanga/data/restbase.dart';
import 'package:mi_pichanga/data/rr/request/reserve.request.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/data_field.response.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';
import 'package:mi_pichanga/domain/usecase/field.usecase.dart';

class FieldRepository implements FieldUseCase {
  @override
  listFavoriteByCustomer(int customerId, Function(DataFieldResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.get(
        ApiConstants.listFavoriteByCustomer(customerId),
        (response) => onSuccess(DataFieldResponse.fromJson(response)),
        () => null,
        (baseException) => onError(baseException));
  }

  @override
  listAvailable(ReserveRequest reserveRequest,
      Function(DataFieldResponse) onSuccess, Function(BaseException) onError) {
    HttpResponse.post(
        reserveRequest,
        ApiConstants.availableFields,
        (response) => onSuccess(DataFieldResponse.fromJson(response)),
        (baseException) => onError(baseException));
  }

  @override
  findById(int id, int customerId, Function(FieldResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.get(
        ApiConstants.fieldById(id, customerId),
        (response) => onSuccess(FieldResponse.fromJson(response)),
        () => null,
        (baseException) => onError(baseException));
  }

  @override
  listByLocation(int locationId, Function(DataFieldResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.get(
        ApiConstants.listFieldByLocation(locationId),
        (r) => onSuccess(DataFieldResponse.fromJson(r)),
        () => null,
        (e) => onError(e));
  }
}
