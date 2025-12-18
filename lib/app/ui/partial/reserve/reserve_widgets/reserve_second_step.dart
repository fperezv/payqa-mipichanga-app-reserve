import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';

import '../reserve.controller.dart';

class ReserveSecondStep extends StatelessWidget {
  Widget build(BuildContext context) {
    return GetBuilder<ReserveController>(
        id: 'secondStep',
        builder: (_) => Visibility(
            visible: _.activeSecondStep,
            child: Container(
              margin: EdgeInsets.only(left: 40, right: 40, top: 10),
              child: Column(
                children: <Widget>[
                  Container(
                    margin: EdgeInsets.only(bottom: 10),
                    width: double.infinity,
                    height: 50,
                    child: FlatButton(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0)),
                      textColor: _.selectedDistrict != null
                          ? Colors.black
                          : Colors.grey,
                      color: Colors.white,
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(Resources.district,
                                width: 15, height: 22),
                            Text(
                              _.selectedDistrict != null
                                  ? _.selectedDistrict
                                  : Strings.selectDistrict,
                              style: TextStyle(
                                  fontSize: 14.0, fontWeight: FontWeight.bold),
                            ),
                            Image.asset(Resources.back_reverse_purple,
                                width: 10, height: 22)
                          ]),
                      onPressed: () {
                        if (_.districts != null)
                          DialogHelper.districts(
                              context,
                              _.districts,
                              (selectedDistricts) => {
                                    if (selectedDistricts.isNotEmpty)
                                      _.selectedDistrict = selectedDistricts
                                          .toString()
                                          .replaceAll("[", "")
                                          .replaceAll("]", ""),
                                    _.filterByDistrict(selectedDistricts)
                                  });
                      },
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                          flex: 1,
                          child: Container(
                              height: 50,
                              child: FlatButton(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  side: BorderSide(
                                      color: ColorsApp.purple, width: 3),
                                ),
                                textColor: ColorsApp.purple,
                                color: Colors.transparent,
                                child: Text(
                                  Strings.previous,
                                  style: TextStyle(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.bold),
                                ),
                                onPressed: () {
                                  _.toFirstStep();
                                },
                              ))),
                      Padding(padding: EdgeInsets.only(right: 10)),
                      Expanded(
                        flex: 1,
                        child: Container(
                          height: 50,
                          child: FlatButton(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0)),
                            textColor: Colors.white,
                            color: ColorsApp.purple,
                            child: Text(
                              Strings.next,
                              style: TextStyle(
                                  fontSize: 14.0, fontWeight: FontWeight.bold),
                            ),
                            onPressed: () {
                              if (_.selectedDistrict != null) _.toThirdStep();
                            },
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            )));
  }
}
