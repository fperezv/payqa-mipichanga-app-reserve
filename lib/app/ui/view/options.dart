import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/ui/view/affiliate.dart';
import 'package:mi_pichanga/app/ui/view/cancel_reservation_info.dart';
import 'package:mi_pichanga/app/ui/view/contact.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';

import 'home/home.dart';

class OptionsPage extends StatefulWidget {
  static Route<dynamic> route() =>
      MaterialPageRoute(builder: (context) => OptionsPage(), settings: RouteSettings(name: "OptionsPage"));

  @override
  _OptionsPageState createState() => _OptionsPageState();
}

class _OptionsPageState extends State<OptionsPage> {
  @override
  Widget build(BuildContext context) {
    Widget widget;
    switch (getScreenSize(MediaQuery.of(context).size.width)) {
      case ScreenSize.small:
        widget = homePageSmall(context);
        break;
      case ScreenSize.small:
        widget = homePageMedium();
        break;
      case ScreenSize.small:
        widget = homePageLarge();
        break;
    }
    return widget;
  }
}

Widget homePageSmall(BuildContext context) {
  return Scaffold(
      appBar: appBarOptions(context),
      body: SafeArea(
          child: Container(
              color: ColorsApp.ultraLightPurple,
              child: SafeArea(
                  child: Scaffold(
                backgroundColor: Colors.transparent,
                body: Container(
                  color: Colors.white,
                  child: ListView(
                    physics: ClampingScrollPhysics(),
                    shrinkWrap: true,
                    children: [
                      InkWell(
                        child: Container(
                          margin: EdgeInsets.all(15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(Strings.clContact,
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold)),
                              Image.asset(
                                Resources.back_reverse,
                                width: 20,
                                height: 20,
                              )
                            ],
                          ),
                        ),
                        onTap: () {
                          Navigator.push(context, ContactPage.route());
                        },
                      ),
                      Container(
                        height: 1,
                        color: ColorsApp.lightGray,
                      ),
                      InkWell(
                        child: Container(
                          margin: EdgeInsets.all(15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(Strings.clAffiliateField,
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold)),
                              Image.asset(
                                Resources.back_reverse,
                                width: 20,
                                height: 20,
                              )
                            ],
                          ),
                        ),
                        onTap: () {
                          Navigator.push(context, AffiliatePage.route());
                        },
                      ),
                      Container(
                        height: 1,
                        color: ColorsApp.lightGray,
                      ),
                      InkWell(
                        child: Container(
                          margin: EdgeInsets.all(15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(Strings.clPoliticCancel,
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold)),
                              Image.asset(
                                Resources.back_reverse,
                                width: 20,
                                height: 20,
                              )
                            ],
                          ),
                        ),
                        onTap: () {
                          Navigator.push(
                              context, CancelReservationInfoPage.route());
                        },
                      )
                    ],
                  ),
                ),
              )))));
}

Widget appBarOptions(BuildContext context) {
  return AppBar(
      centerTitle: true,
      title: Text(Strings.options,
          style: TextStyle(fontSize: 17.0, fontWeight: FontWeight.bold)),
      backgroundColor: Colors.black,
      leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pop();
          }));
}
