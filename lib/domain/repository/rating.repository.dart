import 'package:mi_pichanga/app/utils/api_constants.dart';
import 'package:mi_pichanga/data/restbase.dart';
import 'package:mi_pichanga/data/rr/request/register_rating.request.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/domain/usecase/rating.usecase.dart';

class RatingRepository implements RatingUseCase {
  @override
  favorite(int id, int customerId, Function() onSuccess,
      Function(BaseException) onError) {
    HttpResponse.post202(
        null,
        ApiConstants.favoriteField(id, customerId),
            (status) => onSuccess(),
            (baseException) => onError(baseException),
        "Error al marcar cancha como favorita");
  }

  @override
  noFavorite(int id, int customerId, Function() onSuccess,
      Function(BaseException) onError) {
    HttpResponse.post202(
        null,
        ApiConstants.noFavoriteField(id, customerId),
            (status) => onSuccess(),
            (baseException) => onError(baseException),
        "Error al marcar cancha como no favorita");
  }

  @override
  register(RegisterRatingRequest registerRatingRequest, Function() onSuccess,
      Function(BaseException) onError) {
    HttpResponse.post(
        registerRatingRequest, ApiConstants.registerRating, (_) =>
        onSuccess(), (baseException) => onError(baseException));
  }

  @override
  noFavoriteBool(int id, int customerId, Function(BaseException) onError) async {
    bool value = false;
   await HttpResponse.post202(
        null,
        ApiConstants.noFavoriteField(id, customerId),
            (status) async {
              value = true;
            },
            (baseException) async {
              value = false;
              onError(baseException);
            },
        "Error al eliminar cancha favorita");
   return value;
  }
}
