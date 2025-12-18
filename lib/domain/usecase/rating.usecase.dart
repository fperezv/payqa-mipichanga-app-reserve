import 'package:mi_pichanga/data/rr/request/register_rating.request.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';

abstract class RatingUseCase {
  noFavorite(int id, int customerId, Function() onSuccess,
      Function(BaseException) onError);

  Future<bool> noFavoriteBool(int id, int customerId, Function(BaseException) onError);

  favorite(int id, int customerId, Function() onSuccess,
      Function(BaseException) onError);

  register(RegisterRatingRequest registerRatingRequest, Function() onSuccess,
      Function(BaseException) onError);
}
