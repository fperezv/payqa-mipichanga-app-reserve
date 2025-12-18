import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TutorialController extends GetxController {
  bool activeClose = false;
  BuildContext context;

  TutorialController({this.context});

  showButtonClose() {
    update(['close']);
  }
}
