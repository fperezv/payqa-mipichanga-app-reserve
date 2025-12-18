import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/app/ui/view/profile/profile.view.dart';
import 'package:mi_pichanga/data/rr/request/update.request.dart';
import 'package:mi_pichanga/data/rr/response/customer.response.dart';
import 'package:mi_pichanga/domain/repository/customer.repository.dart';
import 'package:mi_pichanga/domain/repository/user.repository.dart';

class ProfilePresenter {
  UserRepository userRepository;
  CustomerRepository customerRepository;
  ProfileView view;

  ProfilePresenter({this.userRepository, this.customerRepository});

  getCustomer() async {
    if (await getId() != null) {
      view.showLoading();

      userRepository.findCustomerById(await getId(), (customerResponse) {
        view.hideLoading();
        //if (status == 204) {
        //  view.onNoContent();
        //} else {
        view.onCustomerInfo(customerResponse);
        // }
      },
          (baseException) =>
              {view.hideLoading(), view.onError(baseException.message)},
          () => view.onNoContent());
    }
  }

  updateCustomer(
      CustomerResponse customerResponse,
      String email,
      String name,
      String lastName,
      String documentNumber,
      String mobilePhone,
      String bornDate,
      String gender) async {
    view.showLoading();

    final updateRequest = UpdateRequest(
        userId: await getId(),
        email: email,
        id: customerResponse.id,
        name: name,
        documentNumber: documentNumber,
        documentType: customerResponse.documentType != null
            ? customerResponse.documentType
            : 1,
        lastName: lastName,
        mobilePhone: mobilePhone,
        bornDate: bornDate,
        gender: gender);

    customerRepository.update(
        updateRequest,
        (customerResponse) =>
            {view.hideLoading(), view.onUpdateCustomer(customerResponse)},
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)});
  }

  Future<int> getId() async {
    var id = await UserModel.getCurrentId();
    return id;
  }
}
