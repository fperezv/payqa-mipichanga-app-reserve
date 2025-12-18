import 'package:mi_pichanga/data/rr/request/reserve.request.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/data_field.response.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';

abstract class FieldUseCase {

  listFavoriteByCustomer(int customerId, Function(DataFieldResponse) onSuccess, Function(BaseException) onError);

  listAvailable(ReserveRequest reserveRequest, Function(DataFieldResponse) onSuccess, Function(BaseException) onError);

  findById(int id, int customerId, Function(FieldResponse) onSuccess, Function(BaseException) onError);

  listByLocation(int locationId, Function(DataFieldResponse) onSuccess, Function(BaseException) onError);
}