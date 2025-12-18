import 'package:country_code_picker/country_code_picker.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mi_pichanga/app/model/mapper/user.model.mapper.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/view/register/register.presenter.dart';
import 'package:mi_pichanga/app/ui/view/register/register.view.dart';
import 'package:mi_pichanga/app/ui/view/verify/register/verify_register.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/restbase.dart';
import 'package:mi_pichanga/data/rr/response/customer.response.dart';
import 'package:mi_pichanga/data/rr/response/tutorial.response.dart';
import 'package:mi_pichanga/domain/repository/customer.repository.dart';
import 'package:mi_pichanga/domain/repository/information.repository.dart';
import 'package:mi_pichanga/main.dart';

class RegisterPage extends StatefulWidget {
  static Route<dynamic> route() => MaterialPageRoute(
      builder: (context) => RegisterPage(),
      settings: RouteSettings(name: "RegisterPage"));

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> implements RegisterView {
  TextEditingController _nameController = new TextEditingController();
  TextEditingController _lastNameController = new TextEditingController();
  TextEditingController _documentController = new TextEditingController();
  TextEditingController _emailController = new TextEditingController();
  TextEditingController _numberController = new TextEditingController();
  TextEditingController _passwordController = new TextEditingController();
  TextEditingController _repeatPasswordController = new TextEditingController();

  RegisterPresenter _registerPresenter;

  List<TutorialResponse> tutorialList;
  bool _showPassword = false;
  bool _showRepeatPassword = false;
  String _selectedDocument = Strings.dni;
  int _selectedDocumentId = 1;
  String _selectedBornDateFormat;
  String _selectedBornDate;
  String _selectedGender;
  String _selectedGenderId;
  String _countryCode = Strings.prefixCountryCodePeru;
  bool focusDocument;
  bool validateDni = false;
  String validDni = '';

  @override
  void initState() {
    tutorialList = [];
    _registerPresenter = RegisterPresenter(
        userModelMapper: UserModelMapper(),
        customerRepository: CustomerRepository(),
        informationRepository: InformationRepository());

    _registerPresenter.view = this;
    _registerPresenter.getTutorial();

    _documentController.addListener(() async {});
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _lastNameController.dispose();
    _documentController.dispose();
    _emailController.dispose();
    _numberController.dispose();
    _passwordController.dispose();
    _repeatPasswordController.dispose();

    super.dispose();
  }

  bool isValidAllFields() {
    if (_nameController.text.trim().isEmpty) {
      DialogHelper.exit(context, Strings.register, Strings.validateName);
      return false;
    } else {}

    if (_lastNameController.text.trim().isEmpty) {
      DialogHelper.exit(context, Strings.register, Strings.validateLastName);
      return false;
    } else {}

    if (_selectedBornDateFormat == null) {
      DialogHelper.exit(context, Strings.register, Strings.validateBornDate);
      return false;
    } else {}

    if (_selectedGender == null) {
      DialogHelper.exit(context, Strings.register, Strings.validateGender);
      return false;
    } else {}

    if (_documentController.text.trim().isEmpty) {
      DialogHelper.exit(context, Strings.register, Strings.validateDocument);
      return false;
    } else {
      if (_selectedDocumentId == 1) {
        if (_documentController.text.length == 8) {
          if (_isInteger(_documentController.text)) {
          } else {
            DialogHelper.exit(context, Strings.register,
                Strings.validateDocumentDniJustNumber);
            return false;
          }
        } else {
          DialogHelper.exit(
              context, Strings.register, Strings.validateDocumentDni);
          return false;
        }
      } else if (_selectedDocumentId == 2) {
        if (_documentController.text.length <= 12) {
        } else {
          DialogHelper.exit(
              context, Strings.register, Strings.validateDocumentPas);
          return false;
        }
      } else {
        if (_documentController.text.length <= 14) {
        } else {
          DialogHelper.exit(
              context, Strings.register, Strings.validateDocumentCe);
          return false;
        }
      }
    }

    if (_emailController.text.trim().isEmpty) {
      DialogHelper.exit(context, Strings.register, Strings.validateMail);
      return false;
    } else {
      if (EmailValidator.validate(_emailController.text)) {
      } else {
        DialogHelper.exit(context, Strings.register, Strings.validateValidMail);
        return false;
      }
    }

    if (_numberController.text.trim().isEmpty) {
      DialogHelper.exit(context, Strings.register, Strings.validateCellphone);
      return false;
    } else {
      if (_numberController.text.startsWith("9")) {
        if (_numberController.text.length == 9) {
        } else {
          DialogHelper.exit(
              context, Strings.register, Strings.validateCellphoneLength);
          return false;
        }
      } else {
        DialogHelper.exit(
            context, Strings.register, Strings.validateCellphonePeru);
        return false;
      }
      // if (_countryCode == "+51") {
      //   if (_numberController.text.length == 9) {
      //   } else {
      //     DialogHelper.exit(
      //         context, "Registro", "Número debe tener 9 dígitos", "");
      //     return false;
      //   }
      // } else {}
    }

    if (_passwordController.text.isEmpty) {
      DialogHelper.exit(context, Strings.register, Strings.validPassword);
      return false;
    } else {
      if (_passwordController.text.length > 5) {
      } else {
        DialogHelper.exit(
            context, Strings.register, Strings.validPasswordMustBe6);
        return false;
      }
    }

    if (_repeatPasswordController.text.isEmpty) {
      DialogHelper.exit(context, Strings.register, Strings.validRepeatPassword);
      return false;
    } else {
      if (_passwordController.text == _repeatPasswordController.text) {
      } else {
        DialogHelper.exit(
            context, Strings.register, Strings.validPasswordDontMatch);
        return false;
      }
    }

    if (validateDni) {
      return true;
    } else {
      DialogHelper.exit(context, Strings.register, "Ingresa un dni válido");
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        color: ColorsApp.ultraLightPurple,
        child: GestureDetector(
          child: SafeArea(
              child: Scaffold(
                  backgroundColor: Colors.transparent,
                  body: Center(
                      child: ConstrainedBox(
                          constraints:
                              BoxConstraints(minWidth: 300, maxWidth: 400),
                          child: ListView(
                            padding: EdgeInsets.fromLTRB(20, 60.0, 20, 60.0),
                            shrinkWrap: true,
                            children: <Widget>[
                              Text(
                                Strings.register,
                                style: new TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18.0),
                                textAlign: TextAlign.center,
                              ),
                              Image.asset(Resources.logo),
                              Container(
                                  margin: EdgeInsets.fromLTRB(0, 25, 0, 0),
                                  child: TextField(
                                      controller: _nameController,
                                      maxLength: 100,
                                      autocorrect: false,
                                      enableSuggestions: false,
                                      textCapitalization:
                                          TextCapitalization.words,
                                      decoration: InputDecoration(
                                        counterText: "",
                                        contentPadding: EdgeInsets.all(15.0),
                                        hintText: Strings.name,
                                        hintStyle: TextStyle(
                                            color: ColorsApp.lightGray),
                                        filled: true,
                                        fillColor: Colors.white,
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(8.0)),
                                          borderSide: BorderSide(
                                              color: Colors.white, width: 0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(8.0)),
                                          borderSide: BorderSide(
                                              color: Colors.white, width: 0),
                                        ),
                                      ))),
                              Container(
                                  margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                                  child: TextField(
                                      controller: _lastNameController,
                                      maxLength: 100,
                                      autocorrect: false,
                                      enableSuggestions: false,
                                      textCapitalization:
                                          TextCapitalization.words,
                                      decoration: InputDecoration(
                                        counterText: "",
                                        contentPadding: EdgeInsets.all(15.0),
                                        hintText: Strings.lastName,
                                        hintStyle: TextStyle(
                                            color: ColorsApp.lightGray),
                                        filled: true,
                                        fillColor: Colors.white,
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(8.0)),
                                          borderSide: BorderSide(
                                              color: Colors.white, width: 0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(8.0)),
                                          borderSide: BorderSide(
                                              color: Colors.white, width: 0),
                                        ),
                                      ))),
                              Container(
                                  margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                                  height: 50,
                                  child: FlatButton(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.0)),
                                    textColor: _selectedBornDate != null
                                        ? Colors.black
                                        : ColorsApp.lightGray,
                                    color: Colors.white,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: <Widget>[
                                        Text(
                                            _selectedBornDate != null
                                                ? _selectedBornDate
                                                : "Selecciona fecha de nacimiento",
                                            style: TextStyle(
                                                fontSize: 16.0,
                                                fontWeight: FontWeight.normal)),
                                        Image.asset(Resources.triangule,
                                            width: 12, height: 12)
                                      ],
                                    ),
                                    onPressed: () {
                                      _selectDate();
                                    },
                                  )),
                              Container(
                                  height: 50,
                                  margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                                  child: FlatButton(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.0)),
                                    textColor: _selectedGender != null
                                        ? Colors.black
                                        : ColorsApp.lightGray,
                                    color: Colors.white,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: <Widget>[
                                        Text(
                                            _selectedGender != null
                                                ? _selectedGender
                                                : "Selecciona género",
                                            style: TextStyle(
                                                fontSize: 16.0,
                                                fontWeight: FontWeight.normal)),
                                        Image.asset(Resources.triangule,
                                            width: 12, height: 12)
                                      ],
                                    ),
                                    onPressed: () {
                                      final act = CupertinoActionSheet(
                                          title: Text(Strings.selectOption),
                                          actions: <Widget>[
                                            CupertinoActionSheetAction(
                                              child: Text("MASCULINO"),
                                              onPressed: () {
                                                setState(() {
                                                  _selectedGender = "MASCULINO";
                                                  _selectedGenderId = "M";
                                                });
                                                Navigator.pop(context);
                                              },
                                            ),
                                            CupertinoActionSheetAction(
                                              child: Text("FEMENINO"),
                                              onPressed: () {
                                                setState(() {
                                                  _selectedGender = "FEMENINO";
                                                  _selectedGenderId = "F";
                                                });
                                                Navigator.pop(context);
                                              },
                                            ),
                                            CupertinoActionSheetAction(
                                              child: Text("OTRO"),
                                              onPressed: () {
                                                setState(() {
                                                  _selectedGender = "OTRO";
                                                  _selectedGenderId = "O";
                                                });
                                                Navigator.pop(context);
                                              },
                                            )
                                          ],
                                          cancelButton:
                                              CupertinoActionSheetAction(
                                            child: Text(Strings.slCancel),
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                          ));
                                      showCupertinoModalPopup(
                                          context: context,
                                          builder: (BuildContext context) =>
                                              act);
                                    },
                                  )),
                              Container(
                                  margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                                  child: Row(
                                    children: [
                                      // Expanded(
                                      //   flex: 1,
                                      //   child: ,
                                      // ),
                                      Container(
                                          width: 80,
                                          height: 50,
                                          child: FlatButton(
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8.0)),
                                            textColor: ColorsApp.lightGray,
                                            color: Colors.white,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: <Widget>[
                                                Text(_selectedDocument,
                                                    style: TextStyle(
                                                      fontSize: 14.0,
                                                    )),
                                                Image.asset(Resources.triangule,
                                                    width: 12, height: 12)
                                              ],
                                            ),
                                            onPressed: () {
                                              final act = CupertinoActionSheet(
                                                  title: Text(
                                                      Strings.selectOption),
                                                  actions: <Widget>[
                                                    CupertinoActionSheetAction(
                                                      child: Text(Strings.dni),
                                                      onPressed: () {
                                                        setState(() {
                                                          _selectedDocument =
                                                              Strings.dni;
                                                          _selectedDocumentId =
                                                              1;
                                                        });
                                                        Navigator.pop(context);
                                                      },
                                                    ),
                                                    CupertinoActionSheetAction(
                                                      child: Text(Strings.pas),
                                                      onPressed: () {
                                                        setState(() {
                                                          _selectedDocument =
                                                              Strings.pas;
                                                          _selectedDocumentId =
                                                              2;
                                                        });
                                                        Navigator.pop(context);
                                                      },
                                                    ),
                                                    CupertinoActionSheetAction(
                                                      child: Text(Strings.ce),
                                                      onPressed: () {
                                                        setState(() {
                                                          _selectedDocument =
                                                              Strings.ce;
                                                          _selectedDocumentId =
                                                              3;
                                                        });
                                                        Navigator.pop(context);
                                                      },
                                                    )
                                                  ],
                                                  cancelButton:
                                                      CupertinoActionSheetAction(
                                                    child:
                                                        Text(Strings.slCancel),
                                                    onPressed: () {
                                                      Navigator.pop(context);
                                                    },
                                                  ));
                                              showCupertinoModalPopup(
                                                  context: context,
                                                  builder:
                                                      (BuildContext context) =>
                                                          act);
                                            },
                                          )),
                                      Padding(
                                          padding: EdgeInsets.only(right: 10)),
                                      Expanded(
                                          child: FocusScope(
                                              child: Focus(
                                                  onFocusChange:
                                                      (focus) async {},
                                                  child: TextField(
                                                    controller:
                                                        _documentController,
                                                    onChanged: (_) async {
                                                      if (_documentController
                                                                  .text
                                                                  .trim()
                                                                  .length ==
                                                              8 &&
                                                          _selectedDocumentId ==
                                                              1 &&
                                                          validDni !=
                                                              _documentController
                                                                  .text
                                                                  .trim()) {
                                                        validateDni = false;
                                                        validateDni =
                                                            await HttpResponse
                                                                .validateDni(
                                                                    _documentController
                                                                        .text);
                                                        if (validateDni ==
                                                            true) {
                                                          validDni =
                                                              _documentController
                                                                  .text
                                                                  .trim();
                                                        } else {
                                                          validDni = '';
                                                        }
                                                      } else if (_documentController
                                                              .text
                                                              .trim()
                                                              .length <
                                                          8) {
                                                        validateDni = false;
                                                        validDni = '';
                                                      }
                                                      print(validDni);
                                                    },
                                                    //maxLength: 14,
                                                    autocorrect: false,
                                                    enableSuggestions: false,
                                                    keyboardType:
                                                        _selectedDocumentId == 1
                                                            ? TextInputType
                                                                .number
                                                            : TextInputType
                                                                .text,
                                                    decoration: InputDecoration(
                                                      counterText: "",
                                                      contentPadding:
                                                          EdgeInsets.all(15.0),
                                                      hintStyle: TextStyle(
                                                          color: ColorsApp
                                                              .lightGray),
                                                      filled: true,
                                                      fillColor: Colors.white,
                                                      enabledBorder:
                                                          OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.all(
                                                                Radius.circular(
                                                                    8.0)),
                                                        borderSide: BorderSide(
                                                            color: Colors.white,
                                                            width: 0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.all(
                                                                Radius.circular(
                                                                    8.0)),
                                                        borderSide: BorderSide(
                                                            color: Colors.white,
                                                            width: 0),
                                                      ),
                                                    ),
                                                  )))
                                          /*TextField(
                                          controller: _documentController,
                                          //maxLength: 14,
                                          autocorrect: false,
                                          enableSuggestions: false,
                                          keyboardType: _selectedDocumentId == 1
                                              ? TextInputType.number : TextInputType.text,
                                          decoration: InputDecoration(
                                            counterText: "",
                                            contentPadding:
                                            EdgeInsets.all(15.0),
                                            hintStyle: TextStyle(
                                                color: ColorsApp.lightGray),
                                            filled: true,
                                            fillColor: Colors.white,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(8.0)),
                                              borderSide: BorderSide(
                                                  color: Colors.white,
                                                  width: 0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(8.0)),
                                              borderSide: BorderSide(
                                                  color: Colors.white,
                                                  width: 0),
                                            ),
                                          ),
                                        ),*/
                                          )
                                    ],
                                  )),
                              Container(
                                  margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                                  child: TextField(
                                    controller: _emailController,
                                    maxLength: 300,
                                    autocorrect: false,
                                    enableSuggestions: false,
                                    keyboardType: TextInputType.emailAddress,
                                    decoration: InputDecoration(
                                      counterText: "",
                                      contentPadding: EdgeInsets.all(15.0),
                                      hintText: Strings.mail,
                                      hintStyle:
                                          TextStyle(color: ColorsApp.lightGray),
                                      filled: true,
                                      fillColor: Colors.white,
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(8.0)),
                                        borderSide: BorderSide(
                                            color: Colors.white, width: 0),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(8.0)),
                                        borderSide: BorderSide(
                                            color: Colors.white, width: 0),
                                      ),
                                    ),
                                  )),
                              Container(
                                  margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                                  child: Row(
                                    children: [
                                      Container(
                                          width: 140,
                                          height: 50,
                                          child: FlatButton(
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8.0)),
                                            textColor: ColorsApp.lightGray,
                                            color: Colors.white,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: <Widget>[
                                                CountryCodePicker(
                                                  // Initial selection and favorite can be one of code ('IT') OR dial_code('+39')
                                                  initialSelection:
                                                      Strings.countryCodePeru,
                                                  favorite: [
                                                    Strings.countryCodePeru,
                                                    Strings.countryCodeUSA
                                                  ],
                                                  enabled: false,
                                                  // optional. Shows only country name and flag
                                                  showCountryOnly: false,
                                                  // optional. Shows only country name and flag when popup is closed.
                                                  showOnlyCountryWhenClosed:
                                                      false,
                                                  // optional. aligns the flag and the Text left
                                                  alignLeft: false,
                                                  onChanged: (v) {
                                                    setState(() {
                                                      _countryCode = v.dialCode;
                                                    });
                                                  },
                                                ),
                                                Image.asset(Resources.triangule,
                                                    width: 12, height: 12)
                                              ],
                                            ),
                                            onPressed: () {},
                                          )),
                                      Padding(
                                          padding: EdgeInsets.only(right: 10)),
                                      Expanded(
                                        child: TextFormField(
                                          controller: _numberController,
                                          maxLength: 50,
                                          autocorrect: false,
                                          enableSuggestions: false,
                                          keyboardType: TextInputType.number,
                                          decoration: InputDecoration(
                                            counterText: "",
                                            contentPadding:
                                                EdgeInsets.all(15.0),
                                            hintStyle: TextStyle(
                                                color: ColorsApp.lightGray),
                                            filled: true,
                                            fillColor: Colors.white,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(8.0)),
                                              borderSide: BorderSide(
                                                  color: Colors.white,
                                                  width: 0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(8.0)),
                                              borderSide: BorderSide(
                                                  color: Colors.white,
                                                  width: 0),
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  )),
                              Container(
                                  margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                                  child: TextField(
                                    controller: _passwordController,
                                    obscureText: !_showPassword,
                                    autocorrect: true,
                                    decoration: InputDecoration(
                                      contentPadding: EdgeInsets.all(15.0),
                                      hintText: Strings.password,
                                      hintStyle:
                                          TextStyle(color: ColorsApp.lightGray),
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            _showPassword = !_showPassword;
                                          });
                                        },
                                        icon: Image.asset(
                                            _showPassword
                                                ? Resources.close_eye
                                                : Resources.show_eye,
                                            width: 25,
                                            height: 25),
                                      ),
                                      filled: true,
                                      fillColor: Colors.white,
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(8.0)),
                                        borderSide: BorderSide(
                                            color: Colors.white, width: 0),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(8.0)),
                                        borderSide: BorderSide(
                                            color: Colors.white, width: 0),
                                      ),
                                    ),
                                  )),
                              Container(
                                  margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                                  child: TextField(
                                    controller: _repeatPasswordController,
                                    obscureText: !_showRepeatPassword,
                                    autocorrect: true,
                                    decoration: InputDecoration(
                                      contentPadding: EdgeInsets.all(15.0),
                                      hintText: Strings.repeatPassword,
                                      hintStyle:
                                          TextStyle(color: ColorsApp.lightGray),
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            _showRepeatPassword =
                                                !_showRepeatPassword;
                                          });
                                        },
                                        icon: Image.asset(
                                            _showRepeatPassword
                                                ? Resources.close_eye
                                                : Resources.show_eye,
                                            width: 25,
                                            height: 25),
                                      ),
                                      filled: true,
                                      fillColor: Colors.white,
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(8.0)),
                                        borderSide: BorderSide(
                                            color: Colors.white, width: 0),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(8.0)),
                                        borderSide: BorderSide(
                                            color: Colors.white, width: 0),
                                      ),
                                    ),
                                  )),
                              Container(
                                  height: 50,
                                  margin: EdgeInsets.fromLTRB(0, 20, 0, 0),
                                  child: FlatButton(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.0)),
                                    textColor: Colors.white,
                                    color: ColorsApp.purple,
                                    child: Text(
                                      Strings.clSignUp,
                                      style: TextStyle(
                                          fontSize: 14.0,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    onPressed: () {
                                      if (isValidAllFields())
                                        _registerPresenter.register(
                                            _nameController.text,
                                            _emailController.text,
                                            _passwordController.text,
                                            _documentController.text,
                                            _selectedDocumentId,
                                            _lastNameController.text,
                                            _countryCode +
                                                _numberController.text,
                                            _selectedGenderId,
                                            _selectedBornDateFormat);
                                    },
                                  )),
                              Container(
                                  margin: EdgeInsets.fromLTRB(10, 20, 10, 0),
                                  alignment: Alignment.center,
                                  child: Text.rich(
                                      TextSpan(
                                        text: 'Al registrarme acepto los ',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 15.0,
                                            fontWeight: FontWeight.w500),
                                        children: <TextSpan>[
                                          TextSpan(
                                              text: Strings.termsConditions,
                                              style: TextStyle(
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () =>
                                                    DialogHelper.terms(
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
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () =>
                                                    DialogHelper.politic(
                                                        context,
                                                        Strings.politicPrivacy,
                                                        ""))
                                          // can add more TextSpans here...
                                        ],
                                      ),
                                      textAlign: TextAlign.center)),
                              Container(
                                  height: 50,
                                  margin: EdgeInsets.fromLTRB(0, 20, 0, 0),
                                  child: FlatButton(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                      side: BorderSide(
                                          color: ColorsApp.purple, width: 3),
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
                                  ))
                            ],
                          ))))),
          onTap: () {
            FocusScope.of(context).requestFocus(FocusNode());
          },
        ));
  }

  bool _isInteger(String result) {
    if (result == null) {
      return false;
    }
    return int.tryParse(result) != null;
  }

  Future<void> _selectDate() async {
    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus) {
      currentFocus.unfocus();
    }
    final DateTime d = await showDatePicker(
      context: context,
      locale: Locale('es', "PE"),
      //initialDate: _selectedBornDate == null ? DateTime.now() : DateFormat("dd-MM-yyyy", "es_PE").parse(_selectedBornDate),
      //firstDate: DateTime(1940),
      //lastDate: DateTime(2040),
      initialDate: _selectedBornDate == null
          ? DateTime.now().subtract(Duration(days: 1))
          : DateFormat("dd-MM-yyyy", "es_PE").parse(_selectedBornDate),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().subtract(Duration(days: 1)),
      builder: (context, child) {
        return Theme(
            child: child,
            data: Theme.of(context).copyWith(
              colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: Colors.black), // This will change to light theme.
            ));
      },
    );
    if (d != null)
      _selectedBornDateFormat = (DateFormat("yyyy-MM-dd", "es_PE").format(d));
    _selectedBornDate = (DateFormat("dd-MM-yyyy", "es_PE").format(d));

    setState(() {});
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
  onSuccessRegister(CustomerResponse customerResponse) async {
    var result = await DialogHelper.exit(
        context, Strings.verification, Strings.sendVerificationCode,
        psImage: Resources.ok_green);
    if (result == true) {
      Navigator.of(context).pop(true);
      Navigator.push(
          context,
          VerifyRegisterPage.route(
              customerResponse.user.id, customerResponse, tutorialList));
    }
  }

  @override
  showLoading() {
    DialogHelper.loading(context);
  }

  @override
  onSuccessTutorialInfo(List<TutorialResponse> tutorialResponseList) {
    tutorialList = tutorialResponseList;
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
