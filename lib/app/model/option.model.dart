import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';

class Option {
  int id;
  String image;
  String title;

  Option({this.id, this.image, this.title});

  List<Option> getOptions() {
    return [
      Option(
          id: 0,
          image: Resources.magnifying_glass_home,
          title: Strings.searchField),
      Option(
          id: 1, image: Resources.map_pin_green, title: Strings.clMaps),
      Option(id: 2, image: Resources.field_home, title: Strings.clMyReserves),
      Option(id: 3, image: Resources.bell_home, title: Strings.clNotifications),
      Option(
          id: 4, image: Resources.heart_home, title: Strings.clFavoriteFields)
    ];
  }
}
