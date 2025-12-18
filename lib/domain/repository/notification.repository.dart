import 'package:mi_pichanga/app/utils/api_constants.dart';
import 'package:mi_pichanga/data/restbase.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/page_notification.response.dart';
import 'package:mi_pichanga/domain/usecase/notification.usecase.dart';

class NotificationRepository implements NotificationUseCase {
  @override
  listPaginate(int id, Function(PageNotificationResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.get(
        ApiConstants.paginateNotifications(id),
        (response) => onSuccess(PageNotificationResponse.fromJson(response)),
        () => null,
        (baseException) => onError(baseException));
  }
}
