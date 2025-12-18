import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mi_pichanga/app/model/mapper/user.model.mapper.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/view/home/home.dart';
import 'package:mi_pichanga/app/ui/view/login/login.presenter.dart';
import 'package:mi_pichanga/app/ui/view/login/login.view.dart';
import 'package:mi_pichanga/app/ui/view/recover_password/recover_password.dart';
import 'package:mi_pichanga/app/ui/view/register/register.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/facebook.response.dart';
import 'package:mi_pichanga/domain/repository/user.repository.dart';
import 'package:mi_pichanga/main.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class LoginPage extends StatefulWidget {
  static Route<dynamic> route() => MaterialPageRoute(
      builder: (context) => LoginPage(),
      settings: RouteSettings(name: "LoginPage"));

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> implements LoginView {
  bool _gbShowPassword = false;
  LoginPresenter _loginPresenter;
  TextEditingController _emailController = new TextEditingController();
  TextEditingController _passwordController = new TextEditingController();

  //GOOGLE SIGN IN
  GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email'],
  );

  Future<void> _handleSignOutGoogle() => _googleSignIn.disconnect();

  @override
  void initState() {
    _loginPresenter = LoginPresenter(
        userRepository: UserRepository(), userModelMapper: UserModelMapper());
    _loginPresenter.view = this;

    _googleSignIn.onCurrentUserChanged.listen((GoogleSignInAccount account) {
      _loginPresenter.socialLogin(
          account.id != null ? account.id : "",
          account.email != null ? account.email : "",
          "GOOGLE",
          account.displayName != null ? account.displayName : "");
      _handleSignOutGoogle();
    }, onError: (err) {
      if (err != null) {
        DialogHelper.exit(context, "Google", err.toString());
        print(err.toString());
      }
    });
    _googleSignIn.signInSilently();

    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Resources.bg),
            fit: BoxFit.cover,
          ),
        ),
        child: GestureDetector(
          child: SafeArea(
              child: Scaffold(
                  backgroundColor: Colors.transparent,
                  body: Center(
                      child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: 300, maxWidth: 400),
                    child: ListView(
                      padding: EdgeInsets.fromLTRB(20.0, 80.0, 20.0, 80.0),
                      shrinkWrap: true,
                      children: <Widget>[
                        Container(
                          alignment: Alignment.center,
                          child: Image.asset(Resources.logo),
                        ),
                        Container(
                            margin: EdgeInsets.fromLTRB(0, 40, 0, 0),
                            child: TextField(
                                controller: _emailController,
                                autocorrect: false,
                                enableSuggestions: false,
                                keyboardType: TextInputType.emailAddress,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.all(15.0),
                                  hintText: Strings.mail,
                                  hintStyle:
                                      TextStyle(color: ColorsApp.lightGray),
                                  filled: true,
                                  fillColor: Colors.white,
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8.0)),
                                    borderSide: BorderSide(
                                        color: Colors.white, width: 0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8.0)),
                                    borderSide: BorderSide(
                                        color: Colors.white, width: 0),
                                  ),
                                ),
                                textInputAction: TextInputAction.next,
                                onSubmitted: (_) =>
                                    FocusScope.of(context).nextFocus())),
                        Container(
                            margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                            child: TextField(
                                controller: _passwordController,
                                obscureText: !_gbShowPassword,
                                autocorrect: false,
                                enableSuggestions: false,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.all(15.0),
                                  hintText: Strings.password,
                                  hintStyle:
                                      TextStyle(color: ColorsApp.lightGray),
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        _gbShowPassword = !_gbShowPassword;
                                      });
                                    },
                                    icon: Image.asset(
                                        _gbShowPassword
                                            ? Resources.close_eye
                                            : Resources.show_eye,
                                        width: 25,
                                        height: 25),
                                  ),
                                  filled: true,
                                  fillColor: Colors.white,
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8.0)),
                                    borderSide: BorderSide(
                                        color: Colors.white, width: 0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8.0)),
                                    borderSide: BorderSide(
                                        color: Colors.white, width: 0),
                                  ),
                                ))),
                        Container(
                            height: 50,
                            margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                            child: FlatButton(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0)),
                              textColor: Colors.black,
                              color: Colors.lightGreenAccent,
                              child: Text(
                                Strings.signIn,
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.bold),
                              ),
                              onPressed: () {
                                if (_emailController.text.trim() != "" &&
                                    _passwordController.text.trim() != "") {
                                  _loginPresenter.login(_emailController.text,
                                      _passwordController.text);
                                } else {
                                  DialogHelper.exit(context, Strings.error,
                                      Strings.fieldsEmptyLogin);
                                }
                              },
                            )),
                        Container(
                            margin: EdgeInsets.fromLTRB(0, 20, 0, 30),
                            child: InkWell(
                              child: Text(Strings.forgotPassword,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      decoration: TextDecoration.underline,
                                      color: Colors.white,
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.w500)),
                              onTap: () {
                                Navigator.push(
                                    context, RecoverPasswordPage.route());
                              },
                            )),
                        Container(
                            height: 50,
                            margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                            child: FlatButton(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                side: BorderSide(
                                    color: Colors.lightGreenAccent, width: 3),
                              ),
                              textColor: Colors.lightGreenAccent,
                              color: Colors.transparent,
                              child: Text(
                                Strings.signUp,
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.bold),
                              ),
                              onPressed: () {
                                Navigator.push(context, RegisterPage.route());
                              },
                            )),
                        Container(
                            margin: EdgeInsets.fromLTRB(0, 30, 0, 0),
                            child: Column(
                              children: [
                                Text(
                                    "Inicia sesión con las siguientes plataformas: ",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15.0,
                                        fontWeight: FontWeight.w500)),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 50,
                                        child: FlatButton(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            side: BorderSide(
                                                color: Colors.lightGreenAccent,
                                                width: 3),
                                          ),
                                          color: Colors.transparent,
                                          child: Image.asset(Resources.facebook,
                                              width: 30, height: 30),
                                          onPressed: () {
                                            loginSocialFb();
                                          },
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 50,
                                        child: FlatButton(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            side: BorderSide(
                                                color: Colors.lightGreenAccent,
                                                width: 3),
                                          ),
                                          color: Colors.transparent,
                                          child: Image.asset(Resources.google,
                                              width: 30, height: 30),
                                          onPressed: () {
                                            loginSocialGoogle();
                                          },
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    if (Platform.isIOS)
                                      Expanded(
                                        child: Container(
                                          height: 50,
                                          child: FlatButton(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              side: BorderSide(
                                                  color:
                                                      Colors.lightGreenAccent,
                                                  width: 3),
                                            ),
                                            color: Colors.transparent,
                                            child: Image.asset(Resources.apple,
                                                width: 25, height: 25),
                                            onPressed: () async {
                                              _loginApple();
                                            },
                                          ),
                                        ),
                                      )
                                  ],
                                )
                              ],
                            )),
                        Container(
                            margin: EdgeInsets.fromLTRB(10, 20, 10, 0),
                            // child: Text(
                            //     "Al registrarme acepto los Términos y Condiciones y la Política de privacidad",
                            //     textAlign: TextAlign.center,
                            //     style: TextStyle(
                            //         decoration: TextDecoration.underline,
                            //         color: Colors.white,
                            //         fontSize: 15.0,
                            //         fontWeight: FontWeight.w500)),
                            child: Text.rich(
                                TextSpan(
                                  text: 'Al registrarme acepto los ',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.w500),
                                  children: <TextSpan>[
                                    TextSpan(
                                        text: Strings.termsConditions,
                                        style: TextStyle(
                                          decoration: TextDecoration.underline,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () => DialogHelper.terms(
                                              context,
                                              Strings.termsConditions,
                                              "")),
                                    TextSpan(
                                        text: ' y la ',
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {}),
                                    TextSpan(
                                        text: Strings.politicPrivacy,
                                        style: TextStyle(
                                          decoration: TextDecoration.underline,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () => DialogHelper.politic(
                                              context,
                                              Strings.politicPrivacy,
                                              ""))
                                    // can add more TextSpans here...
                                  ],
                                ),
                                textAlign: TextAlign.center)),
                      ],
                    ),
                  )))),
          onTap: () {
            FocusScope.of(context).requestFocus(FocusNode());
          },
        ));
  }

  _loginApple() async {
    final credential = await SignInWithApple.getAppleIDCredential(scopes: [
      AppleIDAuthorizationScopes.email,
      AppleIDAuthorizationScopes.fullName
    ]);

    print(credential);
//flutter: AuthorizationAppleID(000229.c44940dd50704a90ac522297fde2f4ce.0653, Paolo, Arámbulo, arambulotech@gmail.com, authorizationCode set? true, null)
    _loginPresenter.socialLogin(credential.userIdentifier, credential.email != null ? credential.email : "", "APPLE", (credential.givenName != null ? credential.givenName : "") + (credential.familyName != null ? credential.familyName : ""));
  }

  //FACEBOOK LOGIN IMPLEMENTATION
  Future<void> loginSocialFb() async {
    final LoginResult result = await FacebookAuth.instance
        .login(); // by the fault we request the email and the public profile
    if (result.status == LoginStatus.success) {
      final userData = await FacebookAuth.instance.getUserData(
        fields: "id , name, email",
      );
      final FacebookResponse facebookResponse =
          FacebookResponse.fromJson(userData);
      _loginPresenter.socialLogin(facebookResponse.id, facebookResponse.email,
          "FACEBOOK", facebookResponse.name);
      FacebookAuth.instance.logOut();
    } else {
      DialogHelper.exit(context, "Facebook", result.message);
    }
  }

  //GOOGLE LOGIN IMPLEMENTATION
  Future<void> loginSocialGoogle() async {
    try {
      await _googleSignIn.signIn();
    } catch (error) {
      print(error.toString());
      DialogHelper.exit(context, "Google", error.toString());
    }
  }

  @override
  hideLoading() {
    Navigator.of(context).pop(true);
  }

  @override
  onError(String message) {
    DialogHelper.exit(context, Strings.error, message);
  }

  @override
  onSuccessLogin() {
    Navigator.pop(context);
    Navigator.push(context, HomePage.route());
  }

  @override
  showLoading() {
    DialogHelper.loading(context);
  }

  @override
  onCustomerInfo() {}

  @override
  onNoContent() async {
    var result =
        await DialogHelper.exit(context, Strings.error, Strings.sessionExpired);
    if (result == true) {
      MiPichanga.logout(context);
    }
  }

  @override
  onSuccessLoginSocial() {
    Navigator.pop(context);
    Navigator.push(context, HomePage.route());
  }

  @override
  onCustomerNotFound() async {
    var result =
        await DialogHelper.exit(context, Strings.error, Strings.sessionExpired);
    if (result == true) {
      MiPichanga.logout(context);
    }
  }
}
