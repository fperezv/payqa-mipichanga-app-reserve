import 'package:mi_pichanga/app/utils/api_constants.dart';
import 'package:mi_pichanga/data/restbase.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/hours.response.dart';
import 'package:mi_pichanga/domain/usecase/schedule.usecase.dart';

class ScheduleRepository implements ScheduleUseCase {
  @override
  listAvailableHours(int date, Function(HoursResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.get(
        ApiConstants.availableHours(date),
        (response) => onSuccess(HoursResponse.fromJson(response)),
        () => null,
        (baseException) => onError(baseException));
  }

  @override
  listAvailableHoursByField(int date, int id, Function(HoursResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.get(
        ApiConstants.availableHoursByField(date, id),
        (response) => onSuccess(HoursResponse.fromJson(response)),
        () => null,
        (baseException) => onError(baseException));
  }
}
