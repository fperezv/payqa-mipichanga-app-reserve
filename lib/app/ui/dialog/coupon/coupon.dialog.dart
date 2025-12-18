import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/ui/dialog/coupon/coupon.dialog.presenter.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/coupon.response.dart';
import 'package:mi_pichanga/domain/repository/coupon.repository.dart';

import 'coupon.dialog.view.dart';

class CouponDialog extends StatefulWidget {

  Function(CouponResponse coupon, double totalWithDiscount) onSuccessCode;
  double totalAmount;

  CouponDialog({this.onSuccessCode, this.totalAmount});

  @override
  _CouponDialogState createState() => _CouponDialogState();
}

class _CouponDialogState extends State<CouponDialog>
    with SingleTickerProviderStateMixin
    implements CouponDialogView {

  CouponResponse coupon;
  String couponCode;
  bool isLoading = false;
  CouponDialogPresenter couponDialogPresenter;
  AnimationController _animationImageController;

  TextEditingController _codeController = new TextEditingController();

  @override
  void initState() {
    coupon = null;

    couponDialogPresenter =
        CouponDialogPresenter(couponRepository: CouponRepository());
    couponDialogPresenter.view = this;

    _animationImageController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    )
      ..repeat();

    super.initState();
  }

  @override
  void dispose() {
    _codeController.dispose();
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

  _buildChild(BuildContext context) =>
      Container(
          decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.all(Radius.circular(10))),
          child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    alignment: Alignment.center,
                    child: Padding(
                        padding: EdgeInsets.all(18.0),
                        child: Text(
                          "Ingresa código",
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
                  ListView(
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(20, 0, 20, 20),
                    shrinkWrap: true,
                    children: <Widget>[
                      Container(
                          margin: EdgeInsets.fromLTRB(0, 25, 0, 0),
                          child: TextField(
                              controller: _codeController,
                              onChanged: (_) {
                                setState(() {
                                  couponCode = _codeController.text.isEmpty ? null : _codeController.text;
                                });
                              },
                              maxLength: 10,
                              autocorrect: false,
                              enableSuggestions: false,
                              textCapitalization:
                              TextCapitalization.words,
                              decoration: InputDecoration(
                                counterText: "",
                                contentPadding: EdgeInsets.all(15.0),
                                hintText: "Código",
                                hintStyle: TextStyle(
                                    color: ColorsApp.lightGray),
                                filled: true,
                                fillColor: Colors.white,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(8.0)),
                                  borderSide: BorderSide(
                                      color: Colors.grey, width: 0.5),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(8.0)),
                                  borderSide: BorderSide(
                                      color: Colors.grey, width: 0.5),
                                ),
                              ))),
                      Visibility(
                          visible: coupon == null && isLoading,
                          child: Container(
                            margin: EdgeInsets.only(bottom: 20, top: 20),
                            width: 35,
                            height: 35,
                            child: RotationTransition(
                                alignment: Alignment.center,
                                turns: Tween(begin: 0.0, end: 1.0)
                                    .animate(_animationImageController),
                                child: Image.asset(Resources.loader_purple,
                                    fit: BoxFit.contain,
                                    width: 35,
                                    height: 35)),
                          )
                      ),
                      Visibility(
                        visible: coupon == null && !isLoading && couponCode != null,
                        child: Container(
                            height: 50,
                            margin: EdgeInsets.fromLTRB(0, 20, 0, 0),
                            child: FlatButton(
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(8.0)),
                              textColor: Colors.white,
                              color: ColorsApp.purple,
                              child: Text(
                                "AÑADIR CÓDIGO",
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.bold),
                              ),
                              onPressed: () {
                                FocusScope.of(context).requestFocus(
                                    FocusNode());
                                setState(() {
                                  isLoading = true;
                                  couponDialogPresenter.findByCode(
                                      _codeController.text);
                                });
                              },
                            )),
                      ),
                      Visibility(
                        visible: !isLoading,
                        child: Container(
                            height: 50,
                            margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                            child: FlatButton(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                side: BorderSide(
                                    color: ColorsApp.purple,
                                    width: 3),
                              ),
                              textColor: ColorsApp.purple,
                              color: Colors.transparent,
                              child: Text(
                                Strings.back,
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.bold),
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            )),
                      )
                    ],
                  )
                ],
              )));

  @override
  hideLoading() {
    setState(() {
      isLoading = false;
      _animationImageController.stop();
    });
  }

  showLoading() {
    setState(() {
      _animationImageController.repeat();
    });
  }

  applyDiscount(double percentage, double amount, CouponResponse c) {
    if (percentage == null) {
      if ((widget.totalAmount - amount) < 1) {
        DialogHelper.exit(context, "Cupón inválido", "Lamentablemente no puede usar este cupón, intente probando con uno diferente.");
      } else {
        setState(() {
          coupon = c;
        });
        DialogHelper.exit(context, "Cupón", "Cupón agregado correctamente",
            psImage: Resources.ok_green, completion: () {
              Navigator.pop(context);
              widget.onSuccessCode(c, widget.totalAmount - amount);
            });
      }
    } else {
      if ((((100.0 - percentage) * widget.totalAmount) / 100.0) > 1) {
        DialogHelper.exit(context, "Cupón inválido", "Lamentablemente no puede usar este cupón, intente probando con uno diferente.");
      } else {
        setState(() {
          coupon = c;
        });
        DialogHelper.exit(context, "Cupón", "Cupón agregado correctamente",
            psImage: Resources.ok_green, completion: () {
              Navigator.pop(context);
              widget.onSuccessCode(c, ((100.0 - percentage) * widget.totalAmount) / 100.0);
            });
      }
    }
  }

  @override
  onSuccessCode(CouponResponse c) {
    applyDiscount(c.percentage, c.amount, c);
  }

  @override
  onError(String message) {
    DialogHelper.exit(context, "Cupón", message);
  }

  @override
  onNoContent() {}

  @override
  onCouponDontExist() {
    DialogHelper.exit(context, "Cupón", "Cupón no existe");
  }

}