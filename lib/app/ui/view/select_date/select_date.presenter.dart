import 'package:mi_pichanga/app/ui/view/select_date/select_date.view.dart';
import 'package:mi_pichanga/domain/repository/schedule.repository.dart';

class SelectDatePresenter {
  ScheduleRepository scheduleRepository;
  SelectDateView view;

  SelectDatePresenter({this.scheduleRepository});

  listAvailableHoursByField(int date, int id) {
    view.showLoading();

    scheduleRepository.listAvailableHoursByField(
        date,
        id,
        (hoursResponse) => {
              view.hideLoading(),
              view.onAvailableHoursByField(hoursResponse.hours)
            },
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)});
  }
}
