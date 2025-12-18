import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mi_pichanga/app/model/hours.model.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/row/field_detail_by_maps/delegate/field_detail_by_maps.row.delegate.dart';
import 'package:mi_pichanga/app/ui/row/field_detail_by_maps/field_detail_by_maps.row.dart';
import 'package:mi_pichanga/app/ui/view/field_detail_by_maps/field_detail_by_maps.presenter.dart';
import 'package:mi_pichanga/app/ui/view/field_detail_by_maps/field_detail_by_maps.view.dart';
import 'package:mi_pichanga/app/ui/view/select_date/select_date.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/coupon.response.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';
import 'package:mi_pichanga/data/rr/response/reserve.response.dart';
import 'package:mi_pichanga/domain/repository/rating.repository.dart';
import 'package:mi_pichanga/domain/repository/reserve.repository.dart';
import 'package:mi_pichanga/main.dart';

class FieldDetailByMapsPage extends StatefulWidget {
  FieldResponse fieldResponse;
  String date;

  FieldDetailByMapsPage({this.fieldResponse, this.date});

  static Route<dynamic> route(FieldResponse fieldResponse,
      {String date = ""}) =>
      MaterialPageRoute(
          builder: (context) => FieldDetailByMapsPage(
              fieldResponse: fieldResponse, date: date),
          settings: RouteSettings(name: "FieldDetailByMapsPage"));

  @override
  _FieldDetailByMapsPageState createState() =>
      _FieldDetailByMapsPageState();
}

class _FieldDetailByMapsPageState extends State<FieldDetailByMapsPage>
    implements
        SelectedDateDelegate,
        FieldDetailByMapsView,
        FieldDetailByMapsRowDelegate {
  CouponResponse coupon;
  String selectedDate;
  String date;
  double totalPrice;
  double totalPriceWithDiscount;
  bool isFavoriteField = false;
  List<Marker> markerField = [];
  List<String> selectedHours = [];
  Completer<GoogleMapController> _controller = Completer();

  FieldDetailByMapsPresenter _fieldDetailByMapsPresenter;

  @override
  void initState() {
    super.initState();

    _fieldDetailByMapsPresenter = FieldDetailByMapsPresenter(
        reserveRepository: ReserveRepository(),
        ratingRepository: RatingRepository());
    _fieldDetailByMapsPresenter.view = this;

    markerField.add(Marker(
        markerId: MarkerId("markerField"),
        position: LatLng(widget.fieldResponse.location.latitude,
            widget.fieldResponse.location.longitude)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: appBarFieldDetailByMaps(context),
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Scaffold(
            backgroundColor: ColorsApp.ultraLightPurple,
            floatingActionButton: Container(
              margin: EdgeInsets.only(top: 15),
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                  color: ColorsApp.purple,
                  borderRadius: BorderRadius.all(Radius.circular(20))),
              child: IconButton(
                icon: Icon(
                  Icons.arrow_back_ios_rounded,
                  size: 20,
                  color: Colors.white,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.startTop,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    height: 200,
                    color: Colors.grey,
                    child: GoogleMap(

                      myLocationButtonEnabled: false,
                      mapType: MapType.normal,
                      initialCameraPosition: CameraPosition(
                        target: LatLng(widget.fieldResponse.location.latitude,
                            widget.fieldResponse.location.longitude),
                        zoom: 14.4746,
                      ),
                      markers: Set.from(markerField),
                      onMapCreated: (GoogleMapController controller) {
                        _controller.complete(controller);
                      },
                    ),
                  ),
                  FieldDetailByMapsRow(
                      field: widget.fieldResponse,
                      delegate: this,
                      isFavorite: isFavoriteField),
                  Container(
                    margin: EdgeInsets.only(
                        left: 35, right: 35, top: 20, bottom: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            selectedDate != null
                                ? selectedDate
                                : Strings.dateHourNotSelected,
                            style: TextStyle(
                                fontSize: 16,
                                color: selectedDate != null
                                    ? Colors.black
                                    : Colors.black26,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 5, right: 5),
                        ),
                        GestureDetector(
                          child: Image.asset(Resources.pencil,
                              width: 20, height: 20),
                          onTap: () {
                            Navigator.push(
                                context,
                                SelectDatePage.route(
                                    widget.fieldResponse.id, this, "Cancha por mapas"));
                          },
                        )
                      ],
                    ),
                  ),
                  Container(
                      margin: EdgeInsets.fromLTRB(30, 10, 30, 0),
                      width: double.infinity,
                      height: coupon != null ? 70 : 50,
                      child: FlatButton(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0)),
                        textColor: Colors.grey,
                        color: Colors.white,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                Strings.clPrice + " :",
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w500),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Visibility(
                                    visible: coupon == null,
                                    child: Text(
                                      totalPrice != null
                                          ? Strings.solesSymbol +
                                          totalPrice.toString() +
                                          "0"
                                          : "",
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Visibility(
                                      visible: coupon != null,
                                      child: Text(
                                        totalPrice != null
                                            ? Strings.solesSymbol +
                                            totalPrice.toStringAsFixed(2)
                                            : "0.00",
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 17.0,
                                            fontWeight: FontWeight.normal,
                                            decoration:
                                            TextDecoration.lineThrough),
                                      )),
                                  Visibility(
                                      visible: coupon != null,
                                      child: SizedBox(
                                        height: 5,
                                      )),
                                  Visibility(
                                    visible: coupon != null,
                                  child: Text(
                                    Strings.solesSymbol +
                                        (totalPriceWithDiscount != null
                                            ? totalPriceWithDiscount
                                            .toStringAsFixed(2)
                                            : totalPrice != null
                                            ? Strings.solesSymbol +
                                            totalPrice.toStringAsFixed(2)
                                            : "0.00"),
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 20.0,
                                        fontWeight: FontWeight.bold),
                                  ))
                                ],
                              )
                            ]),
                        onPressed: () {},
                      )),
                  Visibility(
                      visible: coupon == null,
                      child: Container(
                        margin: EdgeInsets.fromLTRB(30, 10, 30, 30),
                        width: double.infinity,
                        height: 50,
                        child: FlatButton(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          textColor: ColorsApp.purple,
                          color: ColorsApp.lightPurple,
                          child: Text(
                            "AGREGAR CUPÓN",
                            style: TextStyle(
                                fontSize: 14.0, fontWeight: FontWeight.bold),
                          ),
                          onPressed: () {
                            if (date != null && selectedHours.isNotEmpty) {
                              DialogHelper.enterCoupon(context, (c, totalWDiscount) =>
                              {
                                //coupon = c,
                                //applyDiscount(coupon.percentage)
                                this.setState(() {
                                  coupon = c;
                                  totalPriceWithDiscount = totalWDiscount;
                                })
                              }, totalPrice);
                            } else {
                              DialogHelper.exit(context, "Cancha por mapas",
                                  Strings.selectDateHour);
                            }
                          },
                        ),
                      )
                  ),
                  Visibility(
                    visible: coupon != null,
                    child: Container(
                        margin: EdgeInsets.fromLTRB(30, 10, 30, 30),
                        width: double.infinity,
                        //height: 50,
                        child: FlatButton(
                          padding: EdgeInsets.fromLTRB(17, 15, 17, 15),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0)),
                          textColor: Colors.grey,
                          color: Colors.white,
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "CUPÓN DE DESCUENTO",
                                  style: TextStyle(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w500),
                                ),
                                Expanded(
                                    flex: 1,
                                    child: Text(
                                      coupon != null ? coupon.code != null
                                          ? coupon.code
                                          : "" : "",
                                      textAlign: TextAlign.right,
                                      style: TextStyle(
                                          color: ColorsApp.lightPurple,
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold),
                                    )
                                )
                              ]),
                          onPressed: () {},
                        )),
                  ),
                  Container(
                    margin: EdgeInsets.fromLTRB(30, 10, 30, 30),
                    width: double.infinity,
                    height: 50,
                    child: FlatButton(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0)),
                      textColor: Colors.white,
                      color: ColorsApp.purple,
                      child: Text(
                        Strings.clReserveField,
                        style: TextStyle(
                            fontSize: 14.0, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        if (date != null && selectedHours.isNotEmpty) {
                          _fieldDetailByMapsPresenter.registerReserve(
                              date,
                              coupon != null ? totalPriceWithDiscount : totalPrice,
                              widget.fieldResponse.id,
                              parseToIntHours(selectedHours));
                        } else {
                          DialogHelper.exit(context, "Cancha por mapas",
                              Strings.selectDateHour);
                        }
                      },
                    ),
                  )
                ],
              ),
            ),
          ),
        ));
  }

  /*applyDiscount(double percentage) {
    setState(() {
      totalPrice = ((100.0 - percentage) * totalPrice) / 100.0;
    });
  }*/

  double calculatePrice(List<String> hours, double price, double nightPrice,
      String nightStartHour) {
    totalPrice = 0.0;

    hours.forEach((hour) {
      if (nightStartHour != "" && nightStartHour != null) {
        if (int.parse(hour[0] + hour[1]) <
            int.parse(nightStartHour[0] + nightStartHour[1])) {
          totalPrice += price;
        } else {
          totalPrice += nightPrice;
        }
      } else {
        totalPrice += price;
      }
    });

    return totalPrice;
  }

  List<Hours> parseToIntHours(List<String> hours) {
    List<Hours> _hours = [];

    hours.forEach((hour) {
      _hours.add(Hours(
          startHour: int.parse(hour[0] + hour[1]),
          endHour: int.parse(hour[0] + hour[1]) + 1));
    });

    return _hours;
  }

  @override
  onSelectedDate(String date, String stringDate, List<String> hours) {
    setState(() {
      selectedDate = stringDate;
      this.date = date;
      this.selectedHours = hours;
      totalPrice = calculatePrice(
          hours,
          widget.fieldResponse.pricePerHour,
          widget.fieldResponse.nightPricePerHour,
          widget.fieldResponse.nightStartHour);
    });
  }

  @override
  hideLoading() {
    Navigator.pop(context);
  }

  @override
  onError(String message) {
    DialogHelper.exit(context, Strings.favoriteField, message);
  }

  @override
  onSuccessReserve(ReserveResponse reserveResponse) {
    DialogHelper.toPay(context, reserveResponse.id, reserveResponse.customer.id,
        reserveResponse.price);
  }

  @override
  showLoading() {
    DialogHelper.loading(context);
  }

  @override
  isFavorite(bool favorite) {
    setState(() {
      isFavoriteField = favorite;
    });
  }

  @override
  chooseFavorite() {
    if (isFavoriteField) {
      _fieldDetailByMapsPresenter.makeNoFavorite(widget.fieldResponse.id);
    } else {
      _fieldDetailByMapsPresenter.makeFavorite(widget.fieldResponse.id);
    }
  }

  @override
  onNoContent() async {
    var result =
    await DialogHelper.exit(context, Strings.error, Strings.sessionExpired);
    if (result == true) {
      MiPichanga.logout(context);
    }
  }
}

Widget appBarFieldDetailByMaps(BuildContext context) {
  return AppBar(
      centerTitle: true,
      automaticallyImplyLeading: false,
      title: Text("Cancha por mapas",
          style: TextStyle(fontSize: 17.0, fontWeight: FontWeight.bold)),
      backgroundColor: Colors.black);
}