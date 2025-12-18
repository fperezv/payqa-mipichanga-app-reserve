import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/view/login/login.dart';
import 'package:mi_pichanga/app/ui/view/new_password/new_password.presenter.dart';
import 'package:mi_pichanga/app/ui/view/new_password/new_password.view.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/domain/repository/user.repository.dart';

class NewPasswordPage extends StatefulWidget {
  int userId;

  NewPasswordPage({this.userId});

  static Route<dynamic> route(int userId) =>
      MaterialPageRoute(builder: (context) => NewPasswordPage(userId: userId), settings: RouteSettings(name: "NewPasswordPage"));

  @override
  _NewPasswordPageState createState() => _NewPasswordPageState(userId: userId);
}

class _NewPasswordPageState extends State<NewPasswordPage>
    implements NewPasswordView {
  int userId;
  NewPasswordPresenter _newPasswordPresenter;

  TextEditingController _password = TextEditingController();
  TextEditingController _repeatPassword = TextEditingController();

  _NewPasswordPageState({this.userId});

  @override
  void initState() {
    super.initState();

    _newPasswordPresenter =
        NewPasswordPresenter(userRepository: UserRepository());
    _newPasswordPresenter.view = this;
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
                  Strings.changePassword,
                  style: new TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 18.0),
                  textAlign: TextAlign.center,
                ),
                Container(
                    margin: EdgeInsets.fromLTRB(0, 25, 0, 0),
                    child: TextField(
                      controller: _password,
                      obscureText: true,
                      autocorrect: true,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.all(15.0),
                        hintText: Strings.password,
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
                    margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                    child: TextField(
                      controller: _repeatPassword,
                      obscureText: true,
                      autocorrect: true,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.all(15.0),
                        hintText: Strings.password,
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
                        Strings.clChangePassword,
                        style: TextStyle(
                            fontSize: 14.0, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        FocusScope.of(context).unfocus();
                        if (_password.text.isEmpty ||
                            _repeatPassword.text.isEmpty) {
                          DialogHelper.exit(context, Strings.slChangePassword,
                              Strings.requiredFields);
                        } else {
                          if (_password.text == _repeatPassword.text) {
                            _newPasswordPresenter.changePassword(
                                _password.text, userId);
                          } else {
                            DialogHelper.exit(context, Strings.slChangePassword,
                                Strings.passwordMustMatch);
                          }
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
                    ))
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
    DialogHelper.exit(context, Strings.changePassword, message);
  }

  @override
  onSuccessChangePassword() async {
    var result = await DialogHelper.exit(
        context, Strings.changePassword, Strings.hasChangePasswordCorrectly,
        psImage: Resources.ok_green);
    if (result == true) {
      Navigator.of(context).pop(true);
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
      Navigator.pushAndRemoveUntil(
          context, LoginPage.route(), (route) => false);
    }
  }
}
