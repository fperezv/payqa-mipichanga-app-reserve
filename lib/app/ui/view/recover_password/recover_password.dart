import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/view/recover_password/recover_password.presenter.dart';
import 'package:mi_pichanga/app/ui/view/recover_password/recover_password.view.dart';
import 'package:mi_pichanga/app/ui/view/verify/password/verify.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/user.response.dart';
import 'package:mi_pichanga/domain/repository/user.repository.dart';
import 'package:mi_pichanga/main.dart';

class RecoverPasswordPage extends StatefulWidget {
  static Route<dynamic> route() =>
      MaterialPageRoute(builder: (context) => RecoverPasswordPage(), settings: RouteSettings(name: "RecoverPasswordPage"));

  @override
  _RecoverPasswordPageState createState() => _RecoverPasswordPageState();
}

class _RecoverPasswordPageState extends State<RecoverPasswordPage>
    implements RecoverPasswordView {
  RecoverPasswordPresenter _recoverPasswordPresenter;

  TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _recoverPasswordPresenter =
        RecoverPasswordPresenter(userRepository: UserRepository());
    _recoverPasswordPresenter.view = this;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        color: ColorsApp.ultraLightPurple,
        child: SafeArea(
            child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Container(
            margin: EdgeInsets.all(40.0),
            alignment: Alignment.center,
            child: ListView(
              children: <Widget>[
                Text(
                  Strings.slRecoverPassword,
                  style: new TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 18.0),
                  textAlign: TextAlign.center,
                ),
                Container(
                    margin: EdgeInsets.fromLTRB(0, 25, 0, 0),
                    child: TextField(
                      keyboardType: TextInputType.emailAddress,
                      autocorrect: true,
                      controller: _emailController,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.all(15.0),
                        hintText: Strings.mail,
                        hintStyle: TextStyle(color: ColorsApp.lightGray),
                        filled: true,
                        fillColor: Colors.white,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8.0)),
                          borderSide: BorderSide(color: Colors.white, width: 0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8.0)),
                          borderSide: BorderSide(color: Colors.white, width: 0),
                        ),
                      ),
                    )),
                Container(
                    height: 50,
                    margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                    child: RaisedButton(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0)),
                      textColor: Colors.white,
                      color: ColorsApp.purple,
                      child: Text(
                        Strings.clRecoverPassword,
                        style: TextStyle(
                            fontSize: 14.0, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        FocusScope.of(context).unfocus();
                        if (_emailController.text.trim() != "") {
                          if (EmailValidator.validate(_emailController.text)) {
                            _recoverPasswordPresenter
                                .requestPassword(_emailController.text);
                          } else {
                            DialogHelper.exit(
                                context,
                                Strings.slRecoverPassword,
                                Strings.validateValidMail);
                          }
                        } else {
                          DialogHelper.exit(context, Strings.slRecoverPassword,
                              Strings.validateMail);
                        }
                      },
                    )),
                Container(
                    height: 50,
                    margin: EdgeInsets.fromLTRB(0, 40, 0, 0),
                    child: FlatButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        side:
                            BorderSide(color: ColorsApp.purple, width: 3),
                      ),
                      child: Text(Strings.back,
                          style: TextStyle(
                              color: ColorsApp.purple,
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold)),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    )),
              ],
            ),
          ),
        )));
  }

  @override
  hideLoading() {
    Navigator.of(context).pop(true);
  }

  @override
  onError(String message) {
    DialogHelper.exit(context, Strings.slRecoverPassword, message);
  }

  @override
  onSuccessRecover(UserResponse userResponse) async {
    var result = await DialogHelper.exit(
        context, Strings.slRecoverPassword, Strings.sendMailRecoverPassword,
        psImage: Resources.ok_purple);
    if (result == true) {
      Navigator.of(context).pop(true);
      Navigator.push(
          context, VerifyPage.route(_emailController.text, userResponse.id));
    }
  }

  @override
  showLoading() {
    DialogHelper.loading(context);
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
