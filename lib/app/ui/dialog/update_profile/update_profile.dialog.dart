import 'dart:io';

import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/app/ui/dialog/update_profile/update_profile.dialog.presenter.dart';
import 'package:mi_pichanga/app/ui/dialog/update_profile/update_profile.dialog.view.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/restbase.dart';
import 'package:mi_pichanga/data/rr/response/customer.response.dart';
import 'package:mi_pichanga/domain/repository/customer.repository.dart';
import 'package:mi_pichanga/main.dart';

import '../dialog_helper.dart';

class UpdateProfileDialog extends StatefulWidget {
  Function onSuccessUpdated;
  UserModel user;

  UpdateProfileDialog({this.onSuccessUpdated, this.user});

  @override
  _UpdateProfileDialogState createState() => _UpdateProfileDialogState();
}

class _UpdateProfileDialogState extends State<UpdateProfileDialog>
    implements UpdateProfileDialogView {
  TextEditingController _nameController = new TextEditingController();
  TextEditingController _lastNameController = new TextEditingController();
  TextEditingController _documentController = new TextEditingController();
  TextEditingController _numberController = new TextEditingController();

  UpdateProfileDialogPresenter updateProfileDialogPresenter;

  String _selectedDocument = Strings.dni;
  int _selectedDocumentId = 1;
  String _selectedBornDateFormat;
  String _selectedBornDate;
  String _selectedGender;
  String _selectedGenderId;
  String _countryCode = Strings.prefixCountryCodePeru;
  bool validateDni = false;

  @override
  void initState() {
    updateProfileDialogPresenter =
        UpdateProfileDialogPresenter(customerRepository: CustomerRepository());
    updateProfileDialogPresenter.view = this;

    setUserData();

    super.initState();
  }

  setUserData() {
    setState(() {
      _nameController.text = widget.user.name;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      elevation: 0,
      child: _buildChild(context),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _lastNameController.dispose();
    _documentController.dispose();
    _numberController.dispose();

    super.dispose();
  }

  bool isValidAllFields() {
    if (_nameController.text
        .trim()
        .isEmpty) {
      DialogHelper.exit(context, Strings.register, Strings.validateName);
      return false;
    } else {}

    if (_lastNameController.text
        .trim()
        .isEmpty) {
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

    if (_documentController.text
        .trim()
        .isEmpty) {
      DialogHelper.exit(context, Strings.register, Strings.validateDocument);
      return false;
    } else {
      if (_selectedDocumentId == 1) {
        if (_documentController.text.length == 8) {
          if (_isInteger(_documentController.text)) {} else {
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
        if (_documentController.text.length <= 12) {} else {
          DialogHelper.exit(
              context, Strings.register, Strings.validateDocumentPas);
          return false;
        }
      } else {
        if (_documentController.text.length <= 14) {} else {
          DialogHelper.exit(
              context, Strings.register, Strings.validateDocumentCe);
          return false;
        }
      }
    }

    if (_numberController.text
        .trim()
        .isEmpty) {
      DialogHelper.exit(context, Strings.register, Strings.validateCellphone);
      return false;
    } else {
      if (_numberController.text.startsWith("9")) {
        if (_numberController.text.length == 9) {} else {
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

    if (validateDni) {
      return true;
    } else {
      DialogHelper.exit(context, Strings.register, "Ingresa un dni válido");
      return false;
    }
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
              colorScheme: Theme
                  .of(context)
                  .colorScheme
                  .copyWith(
                  primary: Colors.black), // This will change to light theme.
            ));
      },
    );
    if (d != null)
      _selectedBornDateFormat = (DateFormat("yyyy-MM-dd", "es_PE").format(d));
    _selectedBornDate = (DateFormat("dd-MM-yyyy", "es_PE").format(d));

    setState(() {});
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
                          "Actualiza tus datos",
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
                                      color: Colors.grey, width: 0.5),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(8.0)),
                                  borderSide: BorderSide(
                                      color: Colors.grey, width: 0.5),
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
                                      color: Colors.grey, width: 0.5),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(8.0)),
                                  borderSide: BorderSide(
                                      color: Colors.grey, width: 0.5),
                                ),
                              ))),
                      Container(
                          margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                          height: 50,
                          child: FlatButton(
                            shape: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                  Radius.circular(8.0)),
                              borderSide: BorderSide(
                                  color: Colors.grey, width: 0.5),
                            ),
                            textColor: _selectedBornDate != null
                                ? Colors.black
                                : ColorsApp.lightGray,
                            color: Colors.white,
                            child:
                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Expanded(
                                  child: Text(
                                      _selectedBornDate != null
                                          ? _selectedBornDate
                                          : "Selecciona fecha de nacimiento",
                                      style: TextStyle(
                                          fontSize: 16.0,
                                          fontWeight: FontWeight.normal), maxLines: 1, softWrap: false),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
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
                            shape: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                  Radius.circular(8.0)),
                              borderSide: BorderSide(
                                  color: Colors.grey, width: 0.5),
                            ),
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
                                    shape: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(8.0)),
                                      borderSide: BorderSide(
                                          color: Colors.grey, width: 0.5),
                                    ),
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
                                  child:
                                  FocusScope(
                                      child: Focus(
                                          onFocusChange: (focus) async {
                                            if (_documentController.text
                                                .trim()
                                                .length == 8 &&
                                                _selectedDocumentId == 1 &&
                                                focus == false) {
                                              validateDni =
                                              await HttpResponse.validateDni(
                                                  _documentController.text);
                                            }
                                          },
                                          child: TextField(
                                            controller: _documentController,
                                            //maxLength: 14,
                                            autocorrect: false,
                                            enableSuggestions: false,
                                            keyboardType: _selectedDocumentId ==
                                                1
                                                ? TextInputType.number
                                                : TextInputType.text,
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
                                                    color: Colors.grey,
                                                    width: 0.5),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(8.0)),
                                                borderSide: BorderSide(
                                                    color: Colors.grey,
                                                    width: 0.5),
                                              ),
                                            ),
                                          )
                                      )
                                  )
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
                          child: Row(
                            children: [
                              Container(
                                  width: 140,
                                  height: 50,
                                  child: FlatButton(
                                    shape: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(8.0)),
                                      borderSide: BorderSide(
                                          color: Colors.grey, width: 0.5),
                                    ),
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
                                          color: Colors.grey,
                                          width: 0.5),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(8.0)),
                                      borderSide: BorderSide(
                                          color: Colors.grey,
                                          width: 0.5),
                                    ),
                                  ),
                                ),
                              )
                            ],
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
                              "GUARDAR",
                              style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold),
                            ),
                            onPressed: () {
                              if (isValidAllFields())
                                updateProfileDialogPresenter.updateCustomer(
                                    widget.user.idCustomer,
                                    widget.user.email,
                                    _nameController.text,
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
                          ))
                    ],
                  )
                ],
              )));

  @override
  hideLoading() {
    Navigator.pop(context);
  }

  @override
  onError(String message) {
    DialogHelper.exit(context, "Actualización de datos", message);
  }

  @override
  onNoContent() async {
    var result =
    await DialogHelper.exit(context, Strings.error, Strings.sessionExpired);
    if (result == true) {
      MiPichanga.logout(context);
    }
  }

  @override
  onUpdateCustomer(CustomerResponse customer) {
    UserModel.updateProfile(
        customer.name,
        customer.lastName,
        customer.documentNumber,
        customer.documentType,
        customer.mobilePhone,
        customer.bornDate,
        customer.gender);
    Navigator.pop(context);
    widget.onSuccessUpdated();
  }

  @override
  showLoading() {
    DialogHelper.loading(context);
  }
}
