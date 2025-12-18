import 'package:mi_pichanga/app/ui/view/base/default.view.dart';
import 'package:mi_pichanga/data/rr/response/app_information.response.dart';

abstract class SplashView extends DefaultView {
  onAppInformation(AppInformationResponse appInformation);
}
