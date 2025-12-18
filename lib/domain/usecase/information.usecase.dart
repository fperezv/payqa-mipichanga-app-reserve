import 'package:mi_pichanga/data/rr/response/app_information.response.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/data_tutorial.response.dart';

abstract class InformationUseCase {
  info(Function(AppInformationResponse) onSuccess,
      Function(BaseException) onError);

  tutorial(Function(DataTutorialResponse) onSuccess,
      Function(BaseException) onError);
}
