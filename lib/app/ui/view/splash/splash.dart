import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:mi_pichanga/app/model/notification.model.dart';
import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/view/home/home.dart';
import 'package:mi_pichanga/app/ui/view/main/main_page.dart';
import 'package:mi_pichanga/app/ui/view/splash/splash.presenter.dart';
import 'package:mi_pichanga/app/ui/view/splash/splash.view.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/app_information.response.dart';
import 'package:mi_pichanga/domain/repository/information.repository.dart';
import 'package:mi_pichanga/domain/repository/user.repository.dart';
import 'package:mi_pichanga/main.dart';
import '../login/login.dart';

class SplashPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> implements SplashView {
  SplashPresenter _splashPresenter;

  @override
  void initState() {
    configureFirebase();

    _splashPresenter = SplashPresenter(
        informationRepository: InformationRepository(),
        userRepository: UserRepository());

    _splashPresenter.view = this;
    _splashPresenter.info();

    this.checkSession();

    super.initState();
  }

  configureFirebase() async {

    var initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    var initSettings =
        InitializationSettings(android: initializationSettingsAndroid);
    await flutterLocalNotificationsPlugin.initialize(initSettings,
        onSelectNotification: (payload) async {
      switch (payload) {
        case "notification":
          Navigator.push(Modular.to.navigator.context, MainPage.route(3));
          break;
        case "reserve":
          Navigator.push(Modular.to.navigator.context, MainPage.route(2));
          break;
        default:
          break;
      }
    });
    //final NotificationAppLaunchDetails notificationAppLaunchDetails = await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();

    FirebaseMessaging.onMessage.listen((message) {
      final notification = NotificationModel.fromMap(message.data);
      RemoteNotification noti = message.notification;
      AndroidNotification android = message.notification.android;
      if (noti != null && android != null) {
        flutterLocalNotificationsPlugin.show(
            noti.hashCode,
            noti.title,
            noti.body,
            NotificationDetails(
                android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              channel.description,
              icon: "@mipmap/ic_launcher",
              // other properties...
            )),
            payload: notification.type);
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      final notification = NotificationModel.fromMap(message.data);

      switch (notification.type) {
        case "notification":
          Navigator.push(Modular.to.navigator.context, MainPage.route(3));
          break;
        case "reserve":
          Navigator.push(Modular.to.navigator.context, MainPage.route(2));
          break;
        default:
          break;
      }
    });

    //FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Resources.bg),
            fit: BoxFit.cover,
          ),
        ),
        child: Align(
          alignment: Alignment.center,
          child: ConstrainedBox(
            constraints: BoxConstraints(
                minWidth: 200, minHeight: 200, maxWidth: 300, maxHeight: 300),
            child: Image.asset(Resources.logo),
          ),
        ),
      ),
    );
  }

  void checkSession() {
    Timer.periodic(Duration(seconds: 3), (time) async {
      var isLoggedIn = await UserModel.isLoggedIn();

      if (isLoggedIn) {
        Navigator.pushAndRemoveUntil(
            context, HomePage.route(), (route) => false);
        time.cancel();
      } else {
        Navigator.pushAndRemoveUntil(
            context, LoginPage.route(), (route) => false);
        time.cancel();
      }
    });
  }

  @override
  onAppInformation(AppInformationResponse appInformation) {}

  @override
  hideLoading() {}

  @override
  onError(String psMessage) {
    DialogHelper.exit(context, Strings.error, psMessage);
  }

  @override
  showLoading() {}

  @override
  onNoContent() async {
    var result =
        await DialogHelper.exit(context, Strings.error, Strings.sessionExpired);
    if (result == true) {
      MiPichanga.logout(context);
    }
  }
}
