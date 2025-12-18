import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';

class VerifyLoadingPage extends StatefulWidget {
  @override
  _VerifyLoadingPageState createState() => _VerifyLoadingPageState();
}

class _VerifyLoadingPageState extends State<VerifyLoadingPage>
    with SingleTickerProviderStateMixin {
  AnimationController _animationImageController;

  @override
  void initState() {
    _animationImageController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    )..repeat();
    super.initState();
  }

  @override
  void dispose() {
    _animationImageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          margin: EdgeInsets.all(40),
          alignment: Alignment.center,
          child: Column(
            children: <Widget>[
              Text(
                Strings.verifyingCode,
                style: TextStyle(fontSize: 17),
              ),
              Padding(
                padding: EdgeInsets.only(top: 40),
              ),
              RotationTransition(
                  turns: Tween(begin: 0.0, end: 1.0)
                      .animate(_animationImageController),
                  child: Image.asset(Resources.loader_purple,
                      fit: BoxFit.contain, width: 80, height: 80))
            ],
          )),
    );
  }
}
