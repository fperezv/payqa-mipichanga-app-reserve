import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mi_pichanga/app/ui/view/tutorial/tutorial.controller.dart';
import 'package:mi_pichanga/app/utils/strings.dart';

import '../home/home.dart';

class TutorialCloseButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<TutorialController>(
      id: 'close',
      builder: (_) => Visibility(
        visible: _.activeClose,
        child: Positioned.fill(
          top: 50.0,
          right: 20.0,
          child: Align(
            alignment: Alignment.topRight,
            child: RaisedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                    context, HomePage.route(), (route) => false);
              },
              child: const Text(Strings.close, style: TextStyle(fontSize: 20)),
              color: Colors.black,
              textColor: Colors.white,
              elevation: 5,
            ),
          ),
        ),
      ),
    );
  }
}
