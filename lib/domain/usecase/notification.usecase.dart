import 'package:mi_pichanga/data/rr/request/paginate.request.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/page_notification.response.dart';

abstract class NotificationUseCase {
  listPaginate(int id, Function(PageNotificationResponse) onSuccess,
      Function(BaseException) onError);
}
