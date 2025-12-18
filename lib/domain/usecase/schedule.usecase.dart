import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/hours.response.dart';

abstract class ScheduleUseCase {
  listAvailableHours(int date, Function(HoursResponse) onSuccess,
      Function(BaseException) onError);

  listAvailableHoursByField(
      int date,
      int id,
      Function(HoursResponse) onSuccess,
      Function(BaseException) onError);
}
