import 'package:mi_pichanga/data/rr/response/field.response.dart';
import 'package:mi_pichanga/app/ui/view/base/default.view.dart';

abstract class FavoritesView extends DefaultView {
  onFavoriteList(List<FieldResponse> fieldListResponse);
}
