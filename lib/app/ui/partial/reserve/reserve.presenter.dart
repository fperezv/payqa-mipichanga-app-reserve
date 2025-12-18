import 'package:mi_pichanga/app/ui/partial/reserve/reserve.view.dart';
import 'package:mi_pichanga/data/rr/request/reserve.request.dart';
import 'package:mi_pichanga/domain/repository/field.repository.dart';
import 'package:mi_pichanga/domain/repository/schedule.repository.dart';

class ReservePresenter {
  ScheduleRepository scheduleRepository;
  FieldRepository fieldRepository;
  ReserveView view;

  ReservePresenter({this.scheduleRepository, this.fieldRepository});

  listAvailableHours(int date) {
    view.showLoading();

    scheduleRepository.listAvailableHours(
        date,
        (hoursResponse) => {
          view.hideLoading(),
          view.onAvailableHours(hoursResponse.hours)
        },
        (baseException) => {
          view.hideLoading(),
          view.onError(baseException.message)
        });
  }

  listAvailable(String date, List<String> hours) {
    view.showLoadingAvailableFields();

    var reserveRequest = ReserveRequest(date: date, hours: hours);

    fieldRepository.listAvailable(
        reserveRequest,
        (fieldResponse) => {
              view.hideLoadingAvailableFields(),
              view.onAvailable(fieldResponse.items)
            },
        (baseException) => {
              view.hideLoadingAvailableFields(),
              view.onError(baseException.message)
            });
  }
}
