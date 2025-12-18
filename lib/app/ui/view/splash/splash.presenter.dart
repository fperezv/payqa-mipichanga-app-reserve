import 'package:mi_pichanga/app/model/app_information.model.dart';
import 'package:mi_pichanga/app/model/mapper/app_information.model.mapper.dart';
import 'package:mi_pichanga/app/ui/view/splash/splash.view.dart';
import 'package:mi_pichanga/data/rr/response/app_information.response.dart';
import 'package:mi_pichanga/domain/repository/information.repository.dart';
import 'package:mi_pichanga/domain/repository/user.repository.dart';

class SplashPresenter {
  InformationRepository informationRepository;
  AppInformationModelMapper appInformationModelMapper;
  UserRepository userRepository;
  SplashView view;

  SplashPresenter({this.informationRepository, this.appInformationModelMapper, this.userRepository});

  info() {
    informationRepository.info(
        (appInformationResponse) => {
              saveInfo(
                  appInformationResponse.affiliate,
                  appInformationResponse.cancel,
                  appInformationResponse.contact,
                  appInformationResponse.politic,
                  appInformationResponse.terms),
              view.onAppInformation(appInformationResponse)
            },
        (poBaseException) =>
            {view.hideLoading(), view.onError(poBaseException.message)});
  }

  saveInfo(String affiliate, String cancel, String contact, String politic,
      String terms) {
    AppInformationModel.saveOrUpdate(AppInformationResponse(
        affiliate: affiliate,
        cancel: cancel,
        contact: contact,
        politic: politic,
        terms: terms));
  }
}
