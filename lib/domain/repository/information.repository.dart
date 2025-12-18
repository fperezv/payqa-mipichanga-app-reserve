import 'package:mi_pichanga/app/utils/api_constants.dart';
import 'package:mi_pichanga/data/restbase.dart';
import 'package:mi_pichanga/data/rr/response/app_information.response.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/data_tutorial.response.dart';
import 'package:mi_pichanga/domain/usecase/information.usecase.dart';

class InformationRepository implements InformationUseCase {
  @override
  info(Function(AppInformationResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.get(
        ApiConstants.appInfo,
        (response) => onSuccess(AppInformationResponse.fromJson(response)),
        () => null,
        (baseException) => onError(baseException));
  }

  @override
  tutorial(Function(DataTutorialResponse) onSuccess,
      Function(BaseException) onError) {
    HttpResponse.get(
        ApiConstants.tutorial,
        (response) => onSuccess(DataTutorialResponse.fromJson(response)),
        () => null,
        (baseException) => onError(baseException));
  }
}
