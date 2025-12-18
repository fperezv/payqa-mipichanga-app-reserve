import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/view/new_password/new_password.dart';
import 'package:mi_pichanga/app/ui/view/profile/profile.presenter.dart';
import 'package:mi_pichanga/app/ui/view/profile/profile.view.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/customer.response.dart';
import 'package:mi_pichanga/domain/repository/customer.repository.dart';
import 'package:mi_pichanga/domain/repository/user.repository.dart';
import 'package:intl/intl.dart';
import 'package:mi_pichanga/main.dart';

class ProfilePage extends StatefulWidget {
  static Route<dynamic> route() =>
      MaterialPageRoute(builder: (context) => ProfilePage(), settings: RouteSettings(name: "ProfilePage"));

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> implements ProfileView {
  CustomerResponse _customer;
  ProfilePresenter _profilePresenter;
  String _selectedBornDateFormat;
  String _selectedBornDate;
  String _selectedGender;
  String _selectedGenderId;
  String _selectedLoginSocial = "";

  String _oldName;
  String _oldLastName;
  String _oldDocument;
  String _oldNumber;
  String _oldEmail;
  String _oldGenderId;
  String _oldBornDateFormat;

  TextEditingController _nameController = TextEditingController();
  TextEditingController _lastNameController = TextEditingController();
  TextEditingController _documentController = TextEditingController();
  TextEditingController _numberController = TextEditingController();
  TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _profilePresenter = ProfilePresenter(
        userRepository: UserRepository(),
        customerRepository: CustomerRepository());
    _profilePresenter.view = this;
    _profilePresenter.getCustomer();

    _nameController.addListener(() {
      setState(() {
        verifyChanges();
      });
    });
    _lastNameController.addListener(() {
      setState(() {
        verifyChanges();
      });
    });
    _documentController.addListener(() {
      setState(() {
        verifyChanges();
      });
    });
    _numberController.addListener(() {
      setState(() {
        verifyChanges();
      });
    });
    _emailController.addListener(() {
      setState(() {
        verifyChanges();
      });
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _lastNameController.dispose();
    _documentController.dispose();
    _numberController.dispose();
    _emailController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorsApp.ultraLightPurple,
        appBar: appBarProfile(this),
        body: SafeArea(
            child: ListView(
          children: [
            Container(
              color: ColorsApp.ultraLightPurple,
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 15, 20, 15),
                child: Text(Strings.general,
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            Container(
                color: Colors.white,
                child: Column(
                  children: [
                    Padding(
                        padding: EdgeInsets.only(left: 20, right: 20),
                        child: Container(
                          height: 40,
                          child: TextField(
                            controller: _nameController,
                            textCapitalization:
                            TextCapitalization.words,
                            autocorrect: false,
                            enableSuggestions: false,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Nombre',
                              hintStyle: TextStyle(color: Colors.black26),
                            ),
                          ),
                        )),
                    Container(
                      color: ColorsApp.ultraLightPurple,
                      height: 2,
                    )
                  ],
                )),
            Container(
                color: Colors.white,
                child: Column(
                  children: [
                    Padding(
                        padding: EdgeInsets.only(left: 20, right: 20),
                        child: Container(
                          height: 40,
                          child: TextField(
                            controller: _lastNameController,
                            textCapitalization:
                            TextCapitalization.words,
                            autocorrect: false,
                            enableSuggestions: false,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Apellidos',
                              hintStyle: TextStyle(color: Colors.black26),
                            ),
                          ),
                        )),
                    Container(
                      color: ColorsApp.ultraLightPurple,
                      height: 2,
                    )
                  ],
                )),
            Container(
                //margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
                height: 40,
                child: FlatButton(
                  textColor: _selectedBornDate != null
                      ? Colors.black
                      : ColorsApp.lightGray,
                  color: Colors.white,
                  padding: EdgeInsets.only(left: 20, right: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                          _selectedBornDate != null
                              ? _selectedBornDate
                              : "Selecciona fecha de nacimiento",
                          style: TextStyle(
                              fontSize: 16.0, fontWeight: FontWeight.normal)),
                      Image.asset(Resources.triangule, width: 12, height: 12)
                    ],
                  ),
                  onPressed: () {
                    _selectDate();
                  },
                )),
            Container(
              color: ColorsApp.ultraLightPurple,
              height: 2,
            ),
            Container(
                height: 40,
                child: FlatButton(
                  textColor: _selectedGender != null
                      ? Colors.black
                      : ColorsApp.lightGray,
                  color: Colors.white,
                  padding: EdgeInsets.only(left: 20, right: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                          _selectedGender != null
                              ? _selectedGender
                              : "Selecciona género",
                          style: TextStyle(
                              fontSize: 16.0, fontWeight: FontWeight.normal)),
                      Image.asset(Resources.triangule, width: 12, height: 12)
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
                                verifyChanges();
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
                                verifyChanges();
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
                                verifyChanges();
                              });
                              Navigator.pop(context);
                            },
                          )
                        ],
                        cancelButton: CupertinoActionSheetAction(
                          child: Text(Strings.slCancel),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ));
                    showCupertinoModalPopup(
                        context: context,
                        builder: (BuildContext context) => act);
                  },
                )),
            Container(
              color: ColorsApp.ultraLightPurple,
              height: 2,
            ),
            Container(
                color: Colors.white,
                child: Column(
                  children: [
                    Padding(
                        padding: EdgeInsets.only(left: 20, right: 20),
                        child: Container(
                          height: 40,
                          child: TextField(
                            controller: _documentController,
                            autocorrect: false,
                            enableSuggestions: false,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Número de documento',
                              hintStyle: TextStyle(color: Colors.black26),
                            ),
                          ),
                        )),
                    Container(
                      color: ColorsApp.ultraLightPurple,
                      height: 2,
                    )
                  ],
                )),
            Container(
                color: Colors.white,
                child: Column(
                  children: [
                    Padding(
                        padding: EdgeInsets.only(left: 20, right: 20),
                        child: Container(
                          height: 40,
                          child: TextField(
                            controller: _numberController,
                            autocorrect: false,
                            enableSuggestions: false,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintStyle: TextStyle(color: Colors.black26),
                              hintText: 'Número telefónico',
                            ),
                          ),
                        )),
                    Container(
                      color: ColorsApp.ultraLightPurple,
                      height: 2,
                    )
                  ],
                )),
            Container(
                color: Colors.white,
                child: Column(
                  children: [
                    Padding(
                        padding: EdgeInsets.only(left: 20, right: 20),
                        child: Container(
                          height: 40,
                          child: TextField(
                            controller: _emailController,
                            autocorrect: false,
                            enableSuggestions: false,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Correo',
                              hintStyle: TextStyle(color: Colors.black26),
                            ),
                          ),
                        ))
                  ],
                )),
            Container(
              color: ColorsApp.ultraLightPurple,
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 15, 20, 15),
                child: Text(Strings.security,
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            Container(
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                        padding: EdgeInsets.only(left: 4, right: 0),
                        child: Container(
                          height: 40,
                          child: FlatButton(
                              child: Text(
                                Strings.slChangePassword,
                                style: TextStyle(
                                  color: ColorsApp.purple,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                              onPressed: () async {
                                Navigator.push(
                                    context,
                                    NewPasswordPage.route(
                                        await _profilePresenter.getId()));
                              }),
                        ))
                  ],
                )),
            Container(
              color: ColorsApp.ultraLightPurple,
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 15, 20, 15),
                child: Text(Strings.legals,
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            Container(
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                        padding: EdgeInsets.only(left: 4, right: 0),
                        child: Container(
                          height: 40,
                          child: FlatButton(
                            child: Text(
                              Strings.termsConditions,
                              style: TextStyle(
                                  color: ColorsApp.purple,
                                  decoration: TextDecoration.underline),
                            ),
                            onPressed: () {
                              DialogHelper.terms(
                                  context, Strings.termsConditions, "");
                            },
                          ),
                        )),
                    Container(
                      color: ColorsApp.ultraLightPurple,
                      height: 2,
                    )
                  ],
                )),
            Container(
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                        padding: EdgeInsets.only(left: 4, right: 0),
                        child: Container(
                          height: 40,
                          child: FlatButton(
                            child: Text(
                              Strings.politicPrivacy,
                              style: TextStyle(
                                  color: ColorsApp.purple,
                                  decoration: TextDecoration.underline),
                            ),
                            onPressed: () {
                              DialogHelper.politic(
                                  context, Strings.politicPrivacy, "");
                            },
                          ),
                        )),
                    Container(
                      color: ColorsApp.ultraLightPurple,
                      height: 2,
                    )
                  ],
                )),
            Container(
              color: ColorsApp.ultraLightPurple,
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 15, 20, 15),
                child: Text(Strings.others,
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            Container(
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                        padding: EdgeInsets.only(left: 4, right: 0),
                        child: Container(
                          height: 40,
                          child: FlatButton(
                            child: Text(
                              Strings.logout,
                              style: TextStyle(
                                  color: ColorsApp.purple,
                                  decoration: TextDecoration.underline),
                            ),
                            onPressed: () {
                              MiPichanga.logout(context);
                            },
                          ),
                        ))
                  ],
                )),
            Container(
              color: ColorsApp.ultraLightPurple,
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 15, 20, 15),
                child: Text("$_selectedLoginSocial",
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        )));
  }

  bool verifyChanges() {
    if (_nameController.text != _oldName) {
      return true;
    }
    if (_lastNameController.text != _oldLastName) {
      return true;
    }
    if (_emailController.text != _oldEmail) {
      return true;
    }
    if (_documentController.text != _oldDocument) {
      return true;
    }
    if (_numberController.text != _oldNumber) {
      return true;
    }
    if (_selectedGenderId != _oldGenderId) {
      return true;
    }
    if (_selectedBornDateFormat != _oldBornDateFormat) {
      return true;
    }
    return false;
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

    setState(() {
      verifyChanges();
    });
  }

  bool isValidAllFields() {
    if (_nameController.text.trim().isEmpty) {
      DialogHelper.exit(context, Strings.profile, Strings.validateName);
      return false;
    } else {}

    if (_lastNameController.text.trim().isEmpty) {
      DialogHelper.exit(context, Strings.profile, Strings.validateLastName);
      return false;
    } else {}

    if (_selectedBornDateFormat == null) {
      DialogHelper.exit(context, Strings.profile, Strings.validateBornDate);
      return false;
    } else {}

    if (_selectedGenderId == null) {
      DialogHelper.exit(context, Strings.profile, Strings.validateGender);
      return false;
    } else {}

    if (_documentController.text.trim().isEmpty) {
      DialogHelper.exit(context, Strings.profile, Strings.validateDocument);
      return false;
    } else {
      if (_customer.documentType == 1) {
        if (_documentController.text.length == 8) {
        } else {
          DialogHelper.exit(context, Strings.profile, Strings.validateDNI);
          return false;
        }
      } else {}
    }

    if (_emailController.text.trim().isEmpty) {
      DialogHelper.exit(context, Strings.profile, Strings.validateMail);
      return false;
    } else {
      if (EmailValidator.validate(_emailController.text)) {
      } else {
        DialogHelper.exit(context, Strings.profile, Strings.validateValidMail);
        return false;
      }
    }

    if (_numberController.text.trim().isEmpty) {
      DialogHelper.exit(context, Strings.profile, Strings.validateCellphone);
      return false;
    } else {}

    return true;
  }

  @override
  hideLoading() {
    Navigator.of(context).pop(true);
  }

  @override
  onCustomerInfo(CustomerResponse customerInfo) async {
    _oldName = customerInfo.name;
    _oldLastName = customerInfo.lastName;
    _oldDocument = customerInfo.documentNumber;
    _oldNumber = customerInfo.mobilePhone;
    if (customerInfo.bornDate != null) {
      _oldBornDateFormat = DateFormat("yyyy-MM-dd", "es_PE").format(
          DateTime.fromMillisecondsSinceEpoch(customerInfo.bornDate).toUtc());
    } else {
      _oldBornDateFormat = null;
    }
    _oldGenderId = customerInfo.gender;
    await UserModel.getCurrentUser().then((value) => _oldEmail = value.email);

    _nameController.text = customerInfo.name;
    _lastNameController.text = customerInfo.lastName;
    _documentController.text = customerInfo.documentNumber;
    _numberController.text = customerInfo.mobilePhone;
    if (customerInfo.bornDate != null) {
      _selectedBornDate = DateFormat("dd-MM-yyyy", "es_PE").format(
          DateTime.fromMillisecondsSinceEpoch(customerInfo.bornDate).toUtc());
      _selectedBornDateFormat = DateFormat("yyyy-MM-dd", "es_PE").format(
          DateTime.fromMillisecondsSinceEpoch(customerInfo.bornDate).toUtc());
    } else {
      _selectedBornDate = null;
      _selectedBornDateFormat = null;
    }

    _selectedGenderId = customerInfo.gender;
    _selectedGender = customerInfo.gender == "M"
        ? "MASCULINO"
        : customerInfo.gender == "F"
            ? "FEMENINO"
            : customerInfo.gender == "O"
                ? "OTRO"
                : null;
    await UserModel.getCurrentUser()
        .then((value) => {
          _emailController.text = value.email,
      if (value.socialName != null)
          _selectedLoginSocial = "Logueado con ${value.socialName}"
        });

    _customer = customerInfo;

    setState(() {});
  }

  @override
  onError(String message) {
    print(message);
    DialogHelper.exit(context, Strings.profile, message);
  }

  @override
  showLoading() {
    DialogHelper.loading(context);
  }

  @override
  onUpdateCustomer(CustomerResponse customerResponse) {
    _oldName = customerResponse.name;
    _oldLastName = customerResponse.lastName;
    _oldDocument = customerResponse.documentNumber;
    _oldNumber = customerResponse.mobilePhone;
    _oldBornDateFormat = DateFormat("yyyy-MM-dd", "es_PE").format(
            DateTime.fromMillisecondsSinceEpoch(customerResponse.bornDate).toUtc()) ??
        null;
    _oldEmail = customerResponse.user.email;
    _oldGenderId = customerResponse.gender;

    _nameController.text = customerResponse.name;
    _lastNameController.text = customerResponse.lastName;
    _documentController.text = customerResponse.documentNumber;
    _numberController.text = customerResponse.mobilePhone;
    _emailController.text = customerResponse.user.email;
    _selectedBornDate = DateFormat("dd-MM-yyyy", "es_PE").format(
            DateTime.fromMillisecondsSinceEpoch(customerResponse.bornDate).toUtc());
    _selectedBornDateFormat = DateFormat("yyyy-MM-dd", "es_PE").format(
            DateTime.fromMillisecondsSinceEpoch(customerResponse.bornDate).toUtc());
    _selectedGenderId = customerResponse.gender;
    _selectedGender = customerResponse.gender == "M"
        ? "MASCULINO"
        : customerResponse.gender == "F"
            ? "FEMENINO"
            : customerResponse.gender == "O"
                ? "OTRO"
                : null;

    UserModel.updateEmail(customerResponse.user.email);
    UserModel.updateProfile(
        customerResponse.name,
        customerResponse.lastName,
        customerResponse.documentNumber,
        customerResponse.documentType,
        customerResponse.mobilePhone,
        customerResponse.bornDate,
        customerResponse.gender);

    DialogHelper.exit(context, Strings.profile, Strings.updateSuccessfully,
        psImage: Resources.ok_green);

    setState(() {
      verifyChanges();
    });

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

Widget appBarProfile(_ProfilePageState _) {
  return AppBar(
    centerTitle: true,
    title: Text("Perfil",
        style: TextStyle(fontSize: 17.0, fontWeight: FontWeight.w400)),
    backgroundColor: Colors.black,
    leading: IconButton(
        icon: Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () {
          Navigator.of(_.context).pop();
        }),
    actions: <Widget>[
      Padding(
          padding: EdgeInsets.only(left: 15.0, right: 15.0),
          child: Visibility(
              visible: _.verifyChanges(),
              child: GestureDetector(
                  onTap: () {
                    if (_.isValidAllFields()) {
                      FocusScope.of(_.context).unfocus();
                      _._profilePresenter.updateCustomer(
                          _._customer,
                          _._emailController.text,
                          _._nameController.text,
                          _._lastNameController.text,
                          _._documentController.text,
                          _._numberController.text,
                          _._selectedBornDateFormat,
                          _._selectedGenderId);
                    }
                  },
                  child: Center(
                    child: Text(
                      Strings.ready,
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ))))
    ],
  );
}
