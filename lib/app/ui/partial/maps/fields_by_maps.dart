import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/view/field_detail_by_maps/field_detail_by_maps.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/data/database/local/local_data.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';
import 'package:mi_pichanga/data/rr/response/location.response.dart';
import 'package:mi_pichanga/domain/repository/field.repository.dart';
import 'package:mi_pichanga/domain/repository/location.repository.dart';

import 'fields_by_maps.presenter.dart';
import 'fields_by_maps.view.dart';

class FieldsByMapsPage extends StatefulWidget {
  int index;

  FieldsByMapsPage({this.index});

  static Route<dynamic> route() =>
      MaterialPageRoute(builder: (context) => FieldsByMapsPage());

  @override
  _FieldsByMapsPageState createState() => _FieldsByMapsPageState();
}

class _FieldsByMapsPageState extends State<FieldsByMapsPage>
    implements FieldsByMapsView {
  Completer<GoogleMapController> _controller = Completer();
  bool showMaps = true;
  FieldsByMapsPresenter fieldsByMapsPresenter;
  List<Marker> markerFieldList = [];
  bool isWasInitiate = false;

  @override
  void initState() {
    fieldsByMapsPresenter = FieldsByMapsPresenter(
        locationRepository: LocationRepository(),
        fieldRepository: FieldRepository());
    fieldsByMapsPresenter.view = this;
    if (Platform.isAndroid) {
      //fieldsByMapsPresenter.listByLocation(-12.0453, -77.0311, 11);
    }
    setLocationsInMap();

    super.initState();
  }

  setLocationsInMap() async {
    final locations = await LocalData.getLocations();
    markerFieldList = locations.map((l) => Marker(
        markerId: MarkerId(l.latitude.toString() + l.longitude.toString()),
        position: LatLng(l.latitude, l.longitude),
        onTap: () {
          fieldsByMapsPresenter.listFieldByLocation(l.id, l.name);
        }))
        .toList();
    setState(() {});
  }

  verifyLocationEnabled() async {
    /*ServiceStatus serviceStatus = await Permission.locationAlways.serviceStatus;
    bool enabled = (serviceStatus == ServiceStatus.enabled);

    print(enabled);
     */
    //var location = Location();
    //bool enabled = await Location().serviceEnabled();
    //print(enabled);
    bool gotEnabled = await Location().requestService();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.index == 1) {
      if (!isWasInitiate) {
        verifyLocationEnabled();
        isWasInitiate = true;
      }
    }
  }

  @override
  void didUpdateWidget(covariant FieldsByMapsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.index == 1) {
      if (!isWasInitiate) {
        verifyLocationEnabled();
        isWasInitiate = true;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorsApp.ultraLightPurple,
        body: Visibility(
          visible: showMaps,
          child: GoogleMap(
              myLocationButtonEnabled: true,
              myLocationEnabled: true,
              mapType: MapType.normal,
              initialCameraPosition: CameraPosition(
                target: LatLng(-12.0453, -77.0311),
                zoom: 11,
              ),
              onMapCreated: (GoogleMapController controller) {
                _controller.complete(controller);
              },
              /*onCameraMove: (position) {
                fieldsByMapsPresenter.listByLocation(position.target.latitude,
                    position.target.longitude, position.zoom.toInt());
              },*/
              markers: Set.from(markerFieldList)),
        ));
  }

  @override
  onLocationList(List<LocationResponse> locations) {
    markerFieldList = locations
        .map((l) => Marker(
            markerId: MarkerId(l.latitude.toString() + l.longitude.toString()),
            position: LatLng(l.latitude, l.longitude),
            onTap: () {
              fieldsByMapsPresenter.listFieldByLocation(l.id, l.name);
            }))
        .toList();

    setState(() {});
  }

  @override
  hideLoading() {
    Navigator.pop(context);
  }

  @override
  onError(String message) {
    DialogHelper.exit(context, "Complejos", message);
  }

  @override
  onNoContent() {}

  @override
  showLoading() {
    DialogHelper.loading(context);
  }

  @override
  onLocationFieldList(List<FieldResponse> fields, String locationName) {
    DialogHelper.fieldList(context, fields, locationName, (f) => {
      Navigator.pop(context),
      Navigator.push(context, FieldDetailByMapsPage.route(f))
    });
  }
}
