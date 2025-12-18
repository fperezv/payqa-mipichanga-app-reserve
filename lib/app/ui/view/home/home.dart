import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:mi_pichanga/app/model/option.model.dart';
import 'package:mi_pichanga/app/ui/view/main/main_page.dart';
import 'package:mi_pichanga/app/ui/view/options.dart';
import 'package:mi_pichanga/app/ui/view/profile/profile.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';

class HomePage extends StatefulWidget {
  static Route<dynamic> route() => MaterialPageRoute(
      builder: (context) => HomePage(),
      settings: RouteSettings(name: "HomePage"));

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    Widget widget;
    switch (getScreenSize(MediaQuery.of(context).size.width)) {
      case ScreenSize.small:
        widget = homePageSmall(context);
        break;
      case ScreenSize.medium:
        widget = homePageMedium();
        break;
      case ScreenSize.large:
        widget = homePageLarge();
        break;
    }
    return widget;
  }
}

enum ScreenSize { small, medium, large }

const _breakPoint1 = 600.0;
const _breakPoint2 = 840.0;

ScreenSize getScreenSize(double width) {
  if (width < _breakPoint1) {
    return ScreenSize.small;
  } else if (width >= _breakPoint1 && width <= _breakPoint2) {
    return ScreenSize.medium;
  } else {
    return ScreenSize.large;
  }
}

Widget homePageSmall(BuildContext context) {
  return Scaffold(
    appBar: appBar(context),
    body: SafeArea(
      child: Container(
          //width: double.infinity,
          //height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(Resources.bg_home),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
              width: double.infinity,
              padding:
                  EdgeInsets.only(top: 50, bottom: 50, left: 20, right: 20),
              alignment: Alignment.center,
              //color: Colors.amber,
              child: NotificationListener<OverscrollIndicatorNotification>(
                onNotification: (overscroll) {
                  overscroll.disallowGlow();
                  return null;
                },
                child: SingleChildScrollView(
                    child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    /*Text(
                      Strings.reserveYourField,
                      style: new TextStyle(
                          fontFamily: 'Roboto',
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 30.0),
                      textAlign: TextAlign.center,
                    ),*/
                    Padding(
                      padding: EdgeInsets.only(top: 50.0),
                    ),
                    //buildItems(context),
                    buildCircleItemsWithBg(context)
                  ],
                )),
              ))),
    ),
  );
}

Container buildCircleItemsWithBg(BuildContext context) {
  return Container(
      //width: 400,
      height: 400,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Image.asset(Resources.ball_home,
                width: 280, height: 280, fit: BoxFit.contain),
          ),
          Positioned(
              top: 40,
              left: ((MediaQuery.of(context).size.width - 40) / 2) - (120),
              child: GestureDetector(
                  child: Container(
                      width: 100,
                      height: 100,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            Option().getOptions()[0].image,
                            fit: BoxFit.contain,
                            width: 30,
                            height: 30,
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 15.0),
                          ),
                          Text(
                            Option().getOptions()[0].title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 10.0),
                          ),
                        ],
                      ),
                      decoration: new BoxDecoration(
                        color: ColorsApp.purple.withOpacity(0.8),
                        shape: BoxShape.circle,
                      )),
                  onTap: () {
                    Navigator.push(
                        context, MainPage.route(Option().getOptions()[0].id));
                  })),
          Positioned(
              top: 40,
              right: ((MediaQuery.of(context).size.width - 40) / 2) - (120),
              child: GestureDetector(
                  child: Container(
                      width: 100,
                      height: 100,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            Option().getOptions()[1].image,
                            fit: BoxFit.contain,
                            width: 30,
                            height: 30,
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 15.0),
                          ),
                          Text(
                            Option().getOptions()[1].title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 10.0),
                          ),
                        ],
                      ),
                      decoration: new BoxDecoration(
                        color: ColorsApp.purple.withOpacity(0.8),
                        shape: BoxShape.circle,
                      )),
                  onTap: () {
                    Navigator.push(
                        context, MainPage.route(Option().getOptions()[1].id));
                  })),
          Positioned(
              bottom: 110,
              left: ((MediaQuery.of(context).size.width - 40) / 2) - (140 + 30),
              child: GestureDetector(
                  child: Container(
                      width: 100,
                      height: 100,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            Option().getOptions()[2].image,
                            fit: BoxFit.contain,
                            width: 30,
                            height: 30,
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 15.0),
                          ),
                          Text(
                            Option().getOptions()[2].title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 10.0),
                          ),
                        ],
                      ),
                      decoration: new BoxDecoration(
                        color: ColorsApp.purple.withOpacity(0.8),
                        shape: BoxShape.circle,
                      )),
                  onTap: () {
                    Navigator.push(
                        context, MainPage.route(Option().getOptions()[2].id));
                  })),
          Positioned(
              bottom: 110,
              right:
                  ((MediaQuery.of(context).size.width - 40) / 2) - (140 + 30),
              child: GestureDetector(
                  child: Container(
                      width: 100,
                      height: 100,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            Option().getOptions()[3].image,
                            fit: BoxFit.contain,
                            width: 30,
                            height: 30,
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 15.0),
                          ),
                          Text(
                            Option().getOptions()[3].title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 10.0),
                          ),
                        ],
                      ),
                      decoration: new BoxDecoration(
                        color: ColorsApp.purple.withOpacity(0.8),
                        shape: BoxShape.circle,
                      )),
                  onTap: () {
                    Navigator.push(
                        context, MainPage.route(Option().getOptions()[3].id));
                  })),
          Positioned(
              bottom: 30,
              left: ((MediaQuery.of(context).size.width - 40) / 2) - 50,
              child: GestureDetector(
                  child: Container(
                      width: 100,
                      height: 100,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            Option().getOptions()[4].image,
                            fit: BoxFit.contain,
                            width: 30,
                            height: 30,
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 15.0),
                          ),
                          Text(
                            Option().getOptions()[4].title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 10.0),
                          ),
                        ],
                      ),
                      decoration: new BoxDecoration(
                        color: ColorsApp.purple.withOpacity(0.8),
                        shape: BoxShape.circle,
                      )),
                  onTap: () {
                    Navigator.push(
                        context, MainPage.route(Option().getOptions()[4].id));
                  })),
          Align(
            alignment: Alignment.center,
            child: Text(
              Strings.reserveYourField,
              style: new TextStyle(
                  fontFamily: 'Roboto',
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20.0,
                  shadows: [
                    Shadow(
                      color: Colors.black,
                      offset: Offset(0.0, 0.0),
                      blurRadius: 30.0,
                    ),
                  ]),
              textAlign: TextAlign.center,
            ),
          )
        ],
      ));
}

Column buildItems(BuildContext context) {
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
              width: 130,
              height: 130,
              child: GestureDetector(
                  child: Card(
                      color: ColorsApp.purple,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            Option().getOptions()[0].image,
                            fit: BoxFit.contain,
                            width: 40,
                            height: 40,
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 15.0),
                          ),
                          Text(
                            Option().getOptions()[0].title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontFamily: 'Roboto',
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13.0),
                          ),
                        ],
                      )),
                  onTap: () {
                    Navigator.push(
                        context, MainPage.route(Option().getOptions()[0].id));
                  })),
          SizedBox(
            width: 10,
          ),
          Container(
              width: 130,
              height: 130,
              child: GestureDetector(
                  child: Card(
                      color: ColorsApp.purple,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            Option().getOptions()[1].image,
                            fit: BoxFit.contain,
                            width: 40,
                            height: 40,
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 15.0),
                          ),
                          Text(
                            Option().getOptions()[1].title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontFamily: 'Roboto',
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13.0),
                          ),
                        ],
                      )),
                  onTap: () {
                    Navigator.push(
                        context, MainPage.route(Option().getOptions()[1].id));
                  }))
        ],
      ),
      SizedBox(
        height: 6,
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
              width: 130,
              height: 130,
              child: GestureDetector(
                  child: Card(
                      color: ColorsApp.purple,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            Option().getOptions()[2].image,
                            fit: BoxFit.contain,
                            width: 40,
                            height: 40,
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 15.0),
                          ),
                          Text(
                            Option().getOptions()[2].title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontFamily: 'Roboto',
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13.0),
                          ),
                        ],
                      )),
                  onTap: () {
                    Navigator.push(
                        context, MainPage.route(Option().getOptions()[2].id));
                  }))
        ],
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
              width: 130,
              height: 130,
              child: GestureDetector(
                  child: Card(
                      color: ColorsApp.purple,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            Option().getOptions()[3].image,
                            fit: BoxFit.contain,
                            width: 40,
                            height: 40,
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 15.0),
                          ),
                          Text(
                            Option().getOptions()[3].title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontFamily: 'Roboto',
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13.0),
                          ),
                        ],
                      )),
                  onTap: () {
                    Navigator.push(
                        context, MainPage.route(Option().getOptions()[3].id));
                  })),
          SizedBox(
            width: 10,
          ),
          Container(
              width: 130,
              height: 130,
              child: GestureDetector(
                  child: Card(
                      color: ColorsApp.purple,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            Option().getOptions()[4].image,
                            fit: BoxFit.contain,
                            width: 40,
                            height: 40,
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 15.0),
                          ),
                          Text(
                            Option().getOptions()[4].title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontFamily: 'Roboto',
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13.0),
                          ),
                        ],
                      )),
                  onTap: () {
                    Navigator.push(
                        context, MainPage.route(Option().getOptions()[4].id));
                  }))
        ],
      )
    ],
  );
}

Widget homePageMedium() {}

Widget homePageLarge() {}

Widget appBar(BuildContext context) {
  return AppBar(
    centerTitle: true,
    title: GestureDetector(
      child: Image.asset(
        Resources.logo_clean,
        fit: BoxFit.cover,
        width: 120,
        height: 30,
      ),
      onTap: () {
        if (context.widget.runtimeType.toString() != "HomePage") {
          Navigator.pushAndRemoveUntil(
              context, HomePage.route(), (route) => false);
        }
      },
    ),
    backgroundColor: Colors.black,
    leading: Padding(
        padding: EdgeInsets.all(15.0),
        child: GestureDetector(
          onTap: () {
            Navigator.push(context, OptionsPage.route());
          },
          child: Image.asset(
            Resources.settings,
            fit: BoxFit.contain,
          ),
        )),
    actions: <Widget>[
      Padding(
          padding: EdgeInsets.only(left: 15.0, right: 15.0),
          child: GestureDetector(
            onTap: () {
              Navigator.push(context, ProfilePage.route());
            },
            child: Image.asset(
              Resources.user,
              fit: BoxFit.contain,
              width: 25,
              height: 25,
            ),
          ))
    ],
  );
}
