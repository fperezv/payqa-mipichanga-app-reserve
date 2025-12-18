import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/view/tutorial/tutorial.dart';
import 'package:mi_pichanga/app/ui/view/verify/register/verify_register.presenter.dart';
import 'package:mi_pichanga/app/ui/view/verify/register/verify_register.view.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/customer.response.dart';
import 'package:mi_pichanga/data/rr/response/tutorial.response.dart';
import 'package:mi_pichanga/domain/repository/user.repository.dart';
import 'package:mi_pichanga/main.dart';
import 'package:pinput/pin_put/pin_put.dart';
import 'package:url_launcher/url_launcher.dart';

class VerifyRegisterPage extends StatefulWidget {
  List<TutorialResponse> tutorialResponseList;
  CustomerResponse customerResponse;
  int id;

  VerifyRegisterPage(
      {this.id, this.customerResponse, this.tutorialResponseList});

  static Route<dynamic> route(int userId, CustomerResponse customerResponse,
          List<TutorialResponse> tutorialResponseList) =>
      MaterialPageRoute(
          builder: (context) => VerifyRegisterPage(
              id: userId,
              customerResponse: customerResponse,
              tutorialResponseList: tutorialResponseList),
          settings: RouteSettings(name: "VerifyRegisterPage"));

  @override
  _VerifyRegisterPageState createState() => _VerifyRegisterPageState();
}

class _VerifyRegisterPageState extends State<VerifyRegisterPage>
    implements VerifyRegisterView {
  VerifyRegisterPresenter _verifyRegisterPresenter;

  final TextEditingController _pinPutController = TextEditingController();
  final FocusNode _pinPutFocusNode = FocusNode();

  BoxDecoration get _pinPutDecoration {
    return BoxDecoration(
      border: Border.all(color: Colors.deepPurpleAccent.withOpacity(.5)),
      borderRadius: BorderRadius.circular(8.0),
    );
  }

  @override
  void initState() {
    super.initState();

    _verifyRegisterPresenter =
        VerifyRegisterPresenter(userRepository: UserRepository());
    _verifyRegisterPresenter.view = this;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        color: ColorsApp.ultraLightPurple,
        child: SafeArea(
            child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Container(
            margin: EdgeInsets.only(
                top: 40.0, bottom: 40.0, left: 32.0, right: 32.0),
            alignment: Alignment.center,
            child: ListView(
              children: <Widget>[
                Text(
                  Strings.insertCode,
                  style: new TextStyle(color: Colors.black, fontSize: 18.0),
                  textAlign: TextAlign.center,
                ),
                Container(
                  margin: EdgeInsets.fromLTRB(0, 30, 0, 0),
                  child: PinPut(
                    animationDuration: Duration(milliseconds: 100),
                    fieldsCount: 6,
                    onSubmit: (String pin) =>
                        {FocusScope.of(context).unfocus()},
                    focusNode: _pinPutFocusNode,
                    controller: _pinPutController,
                    submittedFieldDecoration: _pinPutDecoration.copyWith(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20.0),
                        border: Border.all(
                          color: Colors.lightGreenAccent,
                        )),
                    selectedFieldDecoration: _pinPutDecoration,
                    followingFieldDecoration: _pinPutDecoration.copyWith(
                      borderRadius: BorderRadius.circular(5.0),
                      border: Border.all(
                        color: Colors.deepPurpleAccent.withOpacity(.5),
                      ),
                    ),
                  ),
                ),
                Container(
                    height: 50,
                    margin: EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: RaisedButton(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0)),
                      textColor: Colors.white,
                      color: ColorsApp.purple,
                      child: Text(
                        Strings.next,
                        style: TextStyle(
                            fontSize: 14.0, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        FocusScope.of(context).unfocus();
                        if (_pinPutController.text.length == 6 &&
                            widget.id != null)
                          _verifyRegisterPresenter.validateCode(
                              _pinPutController.text.trim(), widget.id);
                      },
                    )),
                /*Container(
                    margin: EdgeInsets.only(top: 15, left: 20, right: 20),
                    child: Text(
                      Strings.sendCodeDelay,
                      style: new TextStyle(color: Colors.grey, fontSize: 16.0),
                      textAlign: TextAlign.center,
                    )),*/
                Container(
                    margin: EdgeInsets.only(top: 15, left: 20, right: 20),
                    child: Center(
                      child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(children: [
                        TextSpan(
                            text: Strings.sendCodeDelay,
                            style:
                                TextStyle(color: Colors.grey, fontSize: 15.0)),
                        TextSpan(
                            text: 'contacto@mipichanga.com.pe',
                            style: TextStyle(
                                fontSize: 15,
                                color: Colors.blue,
                                decoration: TextDecoration.underline),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                launchURL('mailto:contacto@mipichanga.com.pe');
                              })
                      ])),
                    )),
                Container(
                    margin: EdgeInsets.only(top: 15),
                    child: GestureDetector(
                      child: Text(
                        Strings.dontReceiveEmail,
                        style: new TextStyle(
                            color: Colors.black,
                            fontSize: 15.0,
                            decoration: TextDecoration.underline),
                        textAlign: TextAlign.center,
                      ),
                      onTap: () {
                        _verifyRegisterPresenter.requestCode(widget.id);
                      },
                    )),
                Container(
                    margin: EdgeInsets.only(top: 60),
                    height: 50,
                    child: FlatButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        side: BorderSide(color: ColorsApp.purple, width: 3),
                      ),
                      textColor: ColorsApp.purple,
                      color: Colors.transparent,
                      child: Text(
                        Strings.back,
                        style: TextStyle(
                            fontSize: 14.0, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ))
              ],
            ),
          ),
        )));
  }

  launchURL(String url) async {
    if (await launch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  hideLoading() {
    Navigator.of(context).pop();
  }

  @override
  onError(String message) {
    DialogHelper.exit(context, Strings.validateCode, message);
  }

  @override
  showLoading() {
    DialogHelper.loading(context);
  }

  @override
  showVerifyLoading() {
    DialogHelper.verifyLoading(context);
  }

  @override
  hideVerifyLoading() {
    Navigator.of(context).pop();
  }

  @override
  onSuccessRegisterWithCode() {
    UserModel.newUser(UserModel(
        name: widget.customerResponse.user.name,
        email: widget.customerResponse.user.email,
        password: widget.customerResponse.user.password,
        code: widget.customerResponse.user.code,
        idCustomer: widget.customerResponse.id,
        id: widget.customerResponse.user.id,
        gender: widget.customerResponse.gender,
        bornDate: widget.customerResponse.bornDate,
        documentType: widget.customerResponse.documentType,
        phone: widget.customerResponse.mobilePhone,
        documentNumber: widget.customerResponse.documentNumber,
        lastName: widget.customerResponse.lastName));
    Navigator.pushAndRemoveUntil(context,
        TutorialPage.route(widget.tutorialResponseList), (route) => false);
  }

  @override
  onSuccessRequestCode() {
    DialogHelper.exit(
        context, Strings.verification, Strings.sendVerificationCode,
        psImage: Resources.ok_green);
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
