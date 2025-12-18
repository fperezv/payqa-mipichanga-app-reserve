import 'package:mi_pichanga/app/model/hours.model.dart';
import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/app/ui/view/field_detail/field_detail.view.dart';
import 'package:mi_pichanga/data/rr/request/register_reserve.request.dart';
import 'package:mi_pichanga/domain/repository/field.repository.dart';
import 'package:mi_pichanga/domain/repository/rating.repository.dart';
import 'package:mi_pichanga/domain/repository/reserve.repository.dart';

class FieldDetailPresenter {
  ReserveRepository reserveRepository;
  RatingRepository ratingRepository;
  FieldRepository fieldRepository;
  FieldDetailView view;

  FieldDetailPresenter(
      {this.reserveRepository, this.ratingRepository, this.fieldRepository});

  registerReserve(
      String date, double price, int fieldId, List<Hours> hours) async {
    final registerReserveRequest = RegisterReserveRequest(
        hours: hours,
        date: date,
        customerId: await getId(),
        price: price,
        fieldId: fieldId);

    view.showLoading();

    reserveRepository.register(
        registerReserveRequest,
        (reserveResponse) =>
            {view.hideLoading(), view.onSuccessReserve(reserveResponse)},
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)});
  }

  makeFavorite(int id) async {
    ratingRepository.favorite(id, await getId(), () => {view.isFavorite(true)},
        (baseException) => {view.onError(baseException.message)});
  }

  makeNoFavorite(int id) async {
    ratingRepository.noFavorite(
        id,
        await getId(),
        () => {view.isFavorite(false)},
        (baseException) => {view.onError(baseException.message)});
  }

  findById(int id) async {
    fieldRepository.findById(
        id,
        await getId(),
        (fieldResponse) => {view.fieldInformation(fieldResponse)},
        (baseException) => {view.onError(baseException.message)});
  }

  Future<int> getId() async {
    var id = await UserModel.getCurrentCustomerId();
    return id;
  }
}
