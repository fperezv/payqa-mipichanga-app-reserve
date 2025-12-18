import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:get/get.dart';
import 'package:mi_pichanga/app/ui/partial/reserve/reserve.controller.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/strings.dart';

class ReserveDash extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ReserveController>(
        id: 'dash',
        builder: (_) => Container(
            margin: EdgeInsets.fromLTRB(10, 20, 10, 10),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      alignment: Alignment.center,
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _.activeFirstStep
                              ? ColorsApp.purple
                              : Colors.grey),
                      child: Text(
                        Strings.one,
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      )),
                  Container(
                      margin: EdgeInsets.only(top: 10),
                      alignment: Alignment.center,
                      child: Text(
                        Strings.dateTime,
                        style: TextStyle(
                            color: Colors.grey,
                            fontSize: 10,
                            fontWeight: FontWeight.bold),
                      ))
                ],
              ),
              Padding(
                  padding: EdgeInsets.all(0.0),
                  child: Dash(
                      dashThickness: 3,
                      dashLength: 6,
                      length: 40,
                      dashColor: Colors.grey)),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      alignment: Alignment.center,
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _.activeSecondStep
                              ? ColorsApp.purple
                              : Colors.grey),
                      child: Text(
                        Strings.two,
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      )),
                  Container(
                      margin: EdgeInsets.only(top: 10),
                      alignment: Alignment.center,
                      child: Text(
                        Strings.district,
                        style: TextStyle(
                            color: Colors.grey,
                            fontSize: 10,
                            fontWeight: FontWeight.bold),
                      ))
                ],
              ),
              Padding(
                  padding: EdgeInsets.all(0.0),
                  child: Dash(
                      dashThickness: 3,
                      dashLength: 6,
                      length: 40,
                      dashColor: Colors.grey)),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      alignment: Alignment.center,
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _.activeThirdStep
                              ? ColorsApp.purple
                              : Colors.grey),
                      child: Text(
                        Strings.three,
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      )),
                  Container(
                      margin: EdgeInsets.only(top: 10),
                      alignment: Alignment.center,
                      child: Text(
                        Strings.players,
                        style: TextStyle(
                            color: Colors.grey,
                            fontSize: 10,
                            fontWeight: FontWeight.bold),
                      ))
                ],
              )
            ])));
  }
}
