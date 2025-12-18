import 'package:mi_pichanga/data/rr/response/app_information.response.dart';
import '../app_information.model.dart';
import 'base/base.mapper.dart';

class AppInformationModelMapper
    implements MapperModel<AppInformationModel, AppInformationResponse> {
  @override
  AppInformationModel map(AppInformationResponse response) {
    return AppInformationModel(
        affiliate: response.affiliate,
        cancel: response.cancel,
        contact: response.cancel,
        politic: response.politic,
        terms: response.terms);
  }

  @override
  AppInformationResponse reverseMap(AppInformationModel model) {
    return AppInformationResponse(
        terms: model.terms,
        politic: model.politic,
        contact: model.contact,
        cancel: model.cancel,
        affiliate: model.affiliate);
  }

  @override
  List<AppInformationModel> mapList(List<AppInformationResponse> responseList) {}

  @override
  List<AppInformationResponse> reverseMapList(
      List<AppInformationModel> modelList) {}
}
