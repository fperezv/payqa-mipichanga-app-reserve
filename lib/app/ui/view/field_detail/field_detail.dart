import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mi_pichanga/app/model/hours.model.dart';
import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/row/field_detail/delegate/field_detail.row.delegate.dart';
import 'package:mi_pichanga/app/ui/row/field_detail/field_detail.row.dart';
import 'package:mi_pichanga/app/ui/view/field_detail/field_detail.presenter.dart';
import 'package:mi_pichanga/app/ui/view/field_detail/field_detail.view.dart';
import 'package:mi_pichanga/app/ui/view/home/home.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/coupon.response.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';
import 'package:mi_pichanga/data/rr/response/reserve.response.dart';
import 'package:mi_pichanga/domain/repository/field.repository.dart';
import 'package:mi_pichanga/domain/repository/rating.repository.dart';
import 'package:mi_pichanga/domain/repository/reserve.repository.dart';
import 'package:mi_pichanga/main.dart';

class FieldDetailPage extends StatefulWidget {
  String stringDate;
  String date;
  List<String> hours;
  FieldResponse fieldResponse;

  FieldDetailPage({this.fieldResponse, this.stringDate, this.hours, this.date});

  static Route<dynamic> route(FieldResponse fieldResponse, String stringDate,
          List<String> hours, String date) =>
      MaterialPageRoute(
          builder: (context) => FieldDetailPage(
              fieldResponse: fieldResponse,
              stringDate: stringDate,
              hours: hours,
              date: date),
          settings: RouteSettings(name: "FieldDetailPage"));

  @override
  _FieldDetailPageState createState() => _FieldDetailPageState();
}

class _FieldDetailPageState extends State<FieldDetailPage>
    implements FieldDetailView, FieldDetailRowDelegate {
  CouponResponse coupon;
  bool isFavoriteField = false;
  double totalPrice;
  double totalPriceWithDiscount;
  List<Marker> markerField = [];
  FieldResponse fieldResponse;
  FieldDetailPresenter fieldDetailPresenter;
  Completer<GoogleMapController> _controller = Completer();

  @override
  void initState() {
    super.initState();

    markerField.add(Marker(
        markerId: MarkerId("markerField"),
        position: LatLng(widget.fieldResponse.location.latitude,
            widget.fieldResponse.location.longitude)));

    fieldDetailPresenter = FieldDetailPresenter(
        reserveRepository: ReserveRepository(),
        ratingRepository: RatingRepository(),
        fieldRepository: FieldRepository());
    fieldDetailPresenter.view = this;
    fieldDetailPresenter.findById(widget.fieldResponse.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: appBar(context),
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
                  FieldDetailRow(
                      field: widget.fieldResponse,
                      isFavorite: isFavoriteField,
                      delegate: this,
                      fieldDetail: fieldResponse),
                  Container(
                    margin: EdgeInsets.only(
                        left: 10, right: 10, top: 20, bottom: 20),
                    child: Text(
                      widget.stringDate,
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
                                Strings.clPrice,
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w500),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Visibility(
                                      visible: coupon != null,
                                      child: Text(
                                        Strings.solesSymbol +
                                            calculatePrice(
                                                    widget.fieldResponse
                                                        .pricePerHour,
                                                    widget.fieldResponse
                                                        .nightPricePerHour,
                                                    widget.fieldResponse
                                                        .nightStartHour)
                                                .toStringAsFixed(2),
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
                                  Text(
                                    Strings.solesSymbol +
                                        (totalPriceWithDiscount != null
                                            ? totalPriceWithDiscount
                                                .toStringAsFixed(2)
                                            : calculatePrice(
                                                    widget.fieldResponse
                                                        .pricePerHour,
                                                    widget.fieldResponse
                                                        .nightPricePerHour,
                                                    widget.fieldResponse
                                                        .nightStartHour)
                                                .toStringAsFixed(2)),
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 20.0,
                                        fontWeight: FontWeight.bold),
                                  )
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
                            DialogHelper.enterCoupon(
                                context,
                                (c, totalWDiscount) => {
                                      this.setState(() {
                                        coupon = c;
                                        totalPriceWithDiscount = totalWDiscount;
                                      })
                                    },
                                totalPrice);
                          },
                        ),
                      )),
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
                                      coupon != null
                                          ? coupon.code != null
                                              ? coupon.code
                                              : ""
                                          : "",
                                      textAlign: TextAlign.right,
                                      style: TextStyle(
                                          color: ColorsApp.lightPurple,
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold),
                                    ))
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
                      onPressed: () async {
                        if (await isProfileDataComplete()) {
                          fieldDetailPresenter.registerReserve(
                              widget.date,
                              totalPrice,
                              widget.fieldResponse.id,
                              parseToIntHours());
                        } else {
                          DialogHelper.updateProfile(
                              context,
                              await UserModel.getCurrentUser(),
                              () => {
                                    fieldDetailPresenter.registerReserve(
                                        widget.date,
                                        coupon != null ? totalPriceWithDiscount : totalPrice,
                                        widget.fieldResponse.id,
                                        parseToIntHours())
                                  });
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

  List<Hours> parseToIntHours() {
    List<Hours> _hours = [];

    widget.hours.forEach((hour) {
      _hours.add(Hours(
          startHour: int.parse(hour[0] + hour[1]),
          endHour: int.parse(hour[0] + hour[1]) + 1));
    });

    return _hours;
  }

  double calculatePrice(
      double price, double nightPrice, String nightStartHour) {
    totalPrice = 0.0;

    widget.hours.forEach((hour) {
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

  Future<bool> isProfileDataComplete() async {
    final user = await UserModel.getCurrentUser();

    if (user.name.isNotEmpty &&
        user.lastName.isNotEmpty &&
        user.bornDate != 0 &&
        user.gender.isNotEmpty &&
        user.documentNumber.isNotEmpty &&
        user.documentType != 0 &&
        user.email.isNotEmpty &&
        user.phone.isNotEmpty) {
      return true;
    }
    return false;
  }

  @override
  hideLoading() {
    Navigator.pop(context);
  }

  @override
  onError(String message) {
    DialogHelper.exit(context, Strings.fieldDetail, message);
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
  fieldInformation(FieldResponse fieldResponse) {
    setState(() {
      this.fieldResponse = fieldResponse;
    });
  }

  @override
  chooseFavorite() {
    if (isFavoriteField) {
      fieldDetailPresenter.makeNoFavorite(widget.fieldResponse.id);
    } else {
      fieldDetailPresenter.makeFavorite(widget.fieldResponse.id);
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
