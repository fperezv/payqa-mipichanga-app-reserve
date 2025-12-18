import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/app/ui/dialog/update_profile/update_profile.dialog.view.dart';
import 'package:mi_pichanga/data/rr/request/update.request.dart';
import 'package:mi_pichanga/domain/repository/customer.repository.dart';

class UpdateProfileDialogPresenter {

  CustomerRepository customerRepository;
  UpdateProfileDialogView view;

  UpdateProfileDialogPresenter({this.customerRepository});

  updateCustomer(
      int customerId,
      String email,
      String name,
      String documentNumber,
      int documentType,
      String lastName,
      String mobilePhone,
      String gender,
      String bornDate) async {
    view.showLoading();

    final updateRequest = UpdateRequest(
        userId: await getId(),
        email: email,
        id: customerId,
        name: name,
        documentNumber: documentNumber,
        documentType: documentType,
        lastName: lastName,
        mobilePhone: mobilePhone,
        bornDate: bornDate,
        gender: gender);

    print(email);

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