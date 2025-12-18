import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/app/ui/partial/favorites/favorites.view.dart';
import 'package:mi_pichanga/domain/repository/field.repository.dart';
import 'package:mi_pichanga/domain/repository/rating.repository.dart';

class FavoritesPresenter {
  FieldRepository fieldRepository;
  RatingRepository ratingRepository;
  FavoritesView view;

  FavoritesPresenter({this.fieldRepository, this.ratingRepository});

  listFavoriteFields() async {
    view.showLoading();

    fieldRepository.listFavoriteByCustomer(
        await getId(),
        (dataFieldResponse) =>
            {view.hideLoading(), view.onFavoriteList(dataFieldResponse.items)},
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)});
  }

  Future<bool> makeNoFavoriteBool(int id) async {
    return await ratingRepository.noFavoriteBool(id, await getId(), (baseException) {
     view.onError(baseException.message);
    });
  }

  Future<int> getId() async {
    var id = await UserModel.getCurrentCustomerId();
    return id;
  }
}
