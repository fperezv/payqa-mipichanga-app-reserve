import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:mi_pichanga/app/ui/view/splash/splash.dart';
import 'package:mi_pichanga/data/database/local/local_data.dart';
import 'package:mi_pichanga/data/rr/request/register_location.request.dart';
import 'package:mi_pichanga/domain/repository/location.repository.dart';
import 'package:mi_pichanga/domain/repository/user.repository.dart';
import 'app/model/notification.model.dart';
import 'app/model/user.model.dart';
import 'app/ui/dialog/dialog_helper.dart';
import 'app/ui/view/login/login.dart';
import 'package:background_location/background_location.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  /*flutterLocalNotificationsPlugin.show(
      message.data.hashCode,
      message.notification.title,
      message.notification.body,
      NotificationDetails(
          android: AndroidNotificationDetails(
              channel.id, channel.name, channel.description,
              icon: '@mipmap/ic_launcher'
              // other properties...
              )));*/
  final notification = NotificationModel.fromMap(message.data);
  flutterLocalNotificationsPlugin.show(
      message.hashCode,
      message.data['title'],
      message.data['body'],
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

const AndroidNotificationChannel channel = AndroidNotificationChannel(
  'high_importance_channel', // id
  'High Importance Notifications', // title
  'This channel is used for important notifications.', // description
  importance: Importance.high,
);

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

void main() async {
  HttpOverrides.global = new MyHttpOverrides();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  if (defaultTargetPlatform == TargetPlatform.android) {
    /// Create an Android Notification Channel.
    ///
    /// We use this channel in the `AndroidManifest.xml` file to override the
    /// default FCM channel to enable heads up notifications.
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true, sound: true, badge: true);

  runApp(MiPichanga());
}

class MiPichanga extends StatefulWidget {
  // This widget is the root of your application.

  @override
  _MiPichangaState createState() => _MiPichangaState();

  static logout(BuildContext context) {
    if (context != null) {
      UserModel.deleteUser();
      Navigator.pushAndRemoveUntil(
          context, LoginPage.route(), (route) => false);
    } else {
      UserModel.deleteUser();
      Navigator.pushAndRemoveUntil(
          Modular.to.navigator.context, LoginPage.route(), (route) => false);
    }
  }
}

class _MiPichangaState extends State<MiPichanga> with WidgetsBindingObserver {
  final userRepository = UserRepository();
  final locationRepository = LocationRepository();

  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);

    BackgroundLocation.startLocationService();
    BackgroundLocation.getLocationUpdates((location) async {
      if (await UserModel.getCurrentId() != null) {
        final registerLocationRequest = RegisterLocationRequest(
            userId: await UserModel.getCurrentId(),
            longitude: location.longitude,
            latitude: location.latitude,
            contentAsJson: null,
            altitude: location.altitude);

        userRepository.registerLocation(registerLocationRequest, () => null,
                (e) => DialogHelper.exit(context, "Locación", e.message));
      }
    });

    locationRepository.listAll((r) =>
    {
      LocalData.setLocations(r.items)
    }, (e) =>
    {
      DialogHelper.exit(context, "Complejos", e.message)
    });

    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      if (await UserModel.getCurrentId() != null) {
        userRepository.findById(await UserModel.getCurrentId(), () => null, () {
          DialogHelper.exit(Modular.to.navigator.context, "Usuario",
              "Su sesión es inválida, por favor vuelve a iniciar sesión.",
              completion: () {
                MiPichanga.logout(Modular.to.navigator.context);
              });
        }, (_) => null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        initialRoute: "/",
        onGenerateRoute: Modular.generateRoute,
        navigatorKey: Modular.navigatorKey,
        localizationsDelegates: [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          DefaultCupertinoLocalizations.delegate
        ],
        supportedLocales: [
          const Locale('es'),
        ],
        theme: ThemeData(fontFamily: 'Roboto'),
        debugShowCheckedModeBanner: false,
        home: SplashPage());
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
