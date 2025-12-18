import 'package:mi_pichanga/app/model/mapper/user.model.mapper.dart';
import 'package:mi_pichanga/app/ui/view/register/register.view.dart';
import 'package:mi_pichanga/data/rr/request/register_request.dart';
import 'package:mi_pichanga/domain/repository/customer.repository.dart';
import 'package:mi_pichanga/domain/repository/information.repository.dart';

class RegisterPresenter {
  CustomerRepository customerRepository;
  InformationRepository informationRepository;
  UserModelMapper userModelMapper;
  RegisterView view;

  RegisterPresenter(
      {this.customerRepository,
      this.userModelMapper,
      this.informationRepository});

  register(
      String name,
      String email,
      String password,
      String documentNumber,
      int documentType,
      String lastName,
      String mobilePhone,
      String gender,
      String bornDate) {
    final registerRequest = RegisterRequest(
        name: name,
        email: email,
        password: password,
        documentNumber: documentNumber,
        documentType: documentType,
        lastName: lastName,
        mobilePhone: mobilePhone,
        bornDate: bornDate,
        gender: gender);

    view.showLoading();

    customerRepository.register(
        registerRequest,
        (customerResponse) =>
            {view.hideLoading(), view.onSuccessRegister(customerResponse)},
        (poBaseException) =>
            {view.hideLoading(), view.onError(poBaseException.message)});
  }

  getTutorial() {
    informationRepository.tutorial(
        (dataTutorialResponse) =>
            {view.onSuccessTutorialInfo(dataTutorialResponse.items)},
        (baseException) => {view.onError(baseException.message)});
  }
}
