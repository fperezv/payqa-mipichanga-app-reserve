import 'package:flutter/material.dart';
import 'package:flutter_html_view/flutter_html_view.dart';
import 'package:mi_pichanga/app/model/app_information.model.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:url_launcher/url_launcher.dart';

import 'home/home.dart';

class AffiliatePage extends StatefulWidget {
  static Route<dynamic> route() =>
      MaterialPageRoute(builder: (context) => AffiliatePage(), settings: RouteSettings(name: "AffiliatePage"));

  @override
  _AffiliatePageState createState() => _AffiliatePageState();
}

class _AffiliatePageState extends State<AffiliatePage> {
  String _affiliateInfo = "";

  @override
  void initState() {
    super.initState();
    AppInformationModel.getCurrentInfo()
        .then((value) => _affiliateInfo = value.affiliate.toString());
  }

  @override
  Widget build(BuildContext context) {
    Widget widget;
    switch (getScreenSize(MediaQuery.of(context).size.width)) {
      case ScreenSize.small:
        widget = homePageSmall(context, _affiliateInfo);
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

Widget homePageSmall(BuildContext context, String affiliateData) {
  return Scaffold(
      appBar: appBarOptions(context),
      body: SafeArea(
          child: Container(
              color: ColorsApp.ultraLightPurple,
              child: SafeArea(
                  child: Scaffold(
                      backgroundColor: Colors.transparent,
                      body: Container(
                        height: MediaQuery.of(context).size.height,
                        margin: EdgeInsets.all(20),
                        child: FutureBuilder(
                          future: AppInformationModel.getAffiliateInfo(),
                          builder: (context, snapshot) {
                            if (snapshot.hasData) {
                              return HtmlView(
                                data: snapshot.data,
                              );
                            } else {
                              return HtmlView(data: "");
                            }
                          },
                        ),
                      ))))));
}

launchURL(String url) async {
  if (await launch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}

Widget appBarOptions(BuildContext context) {
  return AppBar(
      centerTitle: true,
      title: Text(Strings.affiliateField,
          style: TextStyle(fontSize: 17.0, fontWeight: FontWeight.bold)),
      backgroundColor: Colors.black,
      leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pop();
          }));
}
