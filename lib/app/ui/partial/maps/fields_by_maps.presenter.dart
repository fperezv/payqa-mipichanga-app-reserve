import 'package:mi_pichanga/domain/repository/field.repository.dart';
import 'package:mi_pichanga/domain/repository/location.repository.dart';

import 'fields_by_maps.view.dart';

class FieldsByMapsPresenter {
  LocationRepository locationRepository;
  FieldRepository fieldRepository;
  FieldsByMapsView view;

  FieldsByMapsPresenter({this.locationRepository, this.fieldRepository});

  listByLocation(double latitude, double longitude, int ratio) {
    locationRepository.listByLocation(latitude, longitude, ratio,
            (r) => view.onLocationList(r.items), (e) =>
            view.onError(e.message));
  }

  listFieldByLocation(int locationId, String locationName) {
    view.showLoading();
    fieldRepository.listByLocation(locationId,
            (r) => {view.hideLoading(), view.onLocationFieldList(r.items, locationName)}, (
            e) =>
        {view.hideLoading(), view.onError(e.message)
        });
  }
}
