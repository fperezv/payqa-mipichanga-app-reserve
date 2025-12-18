import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/ui/dialog/reserve/reserve.dialog.presenter.dart';
import 'package:mi_pichanga/app/ui/dialog/reserve/reserve.dialog.view.dart';
import 'package:mi_pichanga/app/ui/view/pay/web_view_pay.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/utils/api_constants.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/prepare_payment.response.dart';
import 'package:mi_pichanga/data/rr/response/reserve.response.dart';
import 'package:mi_pichanga/domain/repository/reserve.repository.dart';
import 'package:mi_pichanga/main.dart';

class ReserveDialog extends StatefulWidget {
  int reserveId;
  int customerId;
  double amount;

  ReserveDialog(this.reserveId, this.customerId, this.amount);

  @override
  _ReserveDialogState createState() => _ReserveDialogState();
}

class _ReserveDialogState extends State<ReserveDialog>
    with SingleTickerProviderStateMixin
    implements ReserveDialogView {
  bool showPayButton = false;
  AnimationController _animationImageController;
  ReserveDialogPresenter presenter;
  String sessionKey;

  @override
  void initState() {
    super.initState();

    _animationImageController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    )..repeat();

    this.presenter =
        ReserveDialogPresenter(reserveRepository: ReserveRepository());
    this.presenter.view = this;

    this.presenter.preparePayment(widget.reserveId, widget.customerId);
  }

  @override
  void dispose() {
    _animationImageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      elevation: 0,
      child: _buildChild(context),
    );
  }

  _buildChild(BuildContext context) => Container(
        decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.all(Radius.circular(10))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              alignment: Alignment.center,
              child: Padding(
                  padding: EdgeInsets.all(18.0),
                  child: Text(
                    Strings.almostReady,
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  )),
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10))),
            ),
            Container(
                margin: EdgeInsets.all(20),
                child: Column(
                  children: <Widget>[
                    Container(
                      margin: EdgeInsets.only(left: 20, right: 20, bottom: 20),
                      child: Image.asset(Resources.ok_green,
                          height: 80, width: 80),
                    ),
                    Text(
                      Strings.rememberMakePayment,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                      ),
                    ),
                  ],
                )),
            payButton(showPayButton),
            loader(!showPayButton),
            cancelButton()
          ],
        ),
      );

  Visibility payButton(bool _visibility) {
    return Visibility(
        visible: _visibility,
        child: Container(
            width: double.infinity,
            height: 50,
            margin: EdgeInsets.fromLTRB(20, 0, 20, 10),
            child: RaisedButton(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0)),
              color: ColorsApp.purple,
              child: Text(Strings.payNow,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.0,
                      fontWeight: FontWeight.bold)),
              onPressed: () async {
                var stringPath = sessionKey +
                    "&" +
                    widget.reserveId.toString() +
                    "&" +
                    widget.amount.toString();

                var results = await Navigator.push(
                    context,
                    WebViewPayPage.route("https://mipichanga.payqa.dev/" +
                        "pay/${base64.encode(utf8.encode(stringPath))}"));

                print("https://mipichanga.payqa.dev/" +
                    "pay/${base64.encode(utf8.encode(stringPath))}");

                if (results == false) {
                  setState(() {
                    showPayButton = false;

                    _animationImageController.repeat();

                    this
                        .presenter
                        .preparePayment(widget.reserveId, widget.customerId);
                  });
                }
              },
            )));
  }

  Container cancelButton() {
    return Container(
        width: double.infinity,
        height: 50,
        margin: EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: RaisedButton(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0), side: BorderSide(
              color: ColorsApp.purple,
              width: 3)),
          color: Colors.white,
          child: Text("CANCELAR RESERVA",
              style: TextStyle(
                  color: ColorsApp.purple,
                  fontSize: 14.0,
                  fontWeight: FontWeight.bold)),
          onPressed: () {
            presenter.cancelReserve(widget.reserveId);
            //Navigator.pop(context);
          },
        ));
  }

  Visibility loader(bool _visibility) {
    return Visibility(
        visible: _visibility,
        child: Container(
          margin: EdgeInsets.only(bottom: 20, top: 20),
          width: 35,
          height: 35,
          child: RotationTransition(
              alignment: Alignment.center,
              turns: Tween(begin: 0.0, end: 1.0)
                  .animate(_animationImageController),
              child: Image.asset(Resources.loader_purple,
                  fit: BoxFit.contain, width: 35, height: 35)),
        ));
  }

  @override
  hideLoading() {
    setState(() {
      _animationImageController.stop();
    });
  }

  @override
  onError(String message) {
    DialogHelper.exit(context, Strings.reserve, message);
  }

  @override
  onPaymentPrepared(PreparePaymentResponse credentials) {
    setState(() {
      showPayButton = true;
      sessionKey = credentials.sessionKey;
    });
  }

  @override
  showLoading() {}

  @override
  onNoContent() async {
    var result =
        await DialogHelper.exit(context, Strings.error, Strings.sessionExpired);

    if (result == true) {
      MiPichanga.logout(context);
    }
  }

  @override
  onSuccessCancel(ReserveResponse reserve) {
    Navigator.pop(context);
  }

  @override
  hideLoadingCancelReserve() {
    Navigator.pop(context);
  }

  @override
  showLoadingCancelReserve() {
    DialogHelper.loading(context);
  }

}
