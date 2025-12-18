import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/partial/reserve/reserve.controller.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';

class ReserveFirstStep extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ReserveController>(
        id: 'firstStep',
        builder: (_) => Visibility(
            visible: _.activeFirstStep,
            child: Container(
              margin: EdgeInsets.only(left: 40, right: 40, top: 10),
              child: Column(
                children: <Widget>[
                  Container(
                    width: double.infinity,
                    height: 50,
                    child: FlatButton(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0)),
                      textColor:
                          _.selectedDate != null ? Colors.black : Colors.grey,
                      color: Colors.white,
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(Resources.calendar,
                                width: 22, height: 22),
                            FittedBox(
                              fit: BoxFit.fitWidth,
                              child: Text(
                                  _.selectedDate != null
                                      ? _.selectedDayWeek + " " + _.selectedDate
                                      : Strings.selectDate,
                                  style: TextStyle(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.bold)),
                            ),
                            Image.asset(Resources.back_reverse_purple,
                                width: 10, height: 20)
                          ]),
                      onPressed: () {
                        _.selectDate();
                      },
                    ),
                  ),
                  Container(
                      margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                      width: double.infinity,
                      height: 50,
                      child: FlatButton(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0)),
                        textColor:
                            _.selectedHour != null ? Colors.black : Colors.grey,
                        color: Colors.white,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(Resources.clock,
                                  width: 22, height: 22),
                              Text(
                                _.selectedHour != null
                                    ? _.selectedHour
                                    : Strings.selectHour,
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.bold),
                              ),
                              Image.asset(Resources.back_reverse_purple,
                                  width: 10, height: 22)
                            ]),
                        onPressed: () {
                          if (_.availableHours.isNotEmpty)
                            DialogHelper.availableHours(
                                context, _.availableHours, (selectedHours) {
                              if (selectedHours.isNotEmpty)
                                _.parseRangeDate(selectedHours);
                            });
                        },
                      )),
                  Container(
                    margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                    width: double.infinity,
                    height: 50,
                    child: FlatButton(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0)),
                      textColor: Colors.white,
                      color: _.availableFields.isNotEmpty
                          ? ColorsApp.purple
                          : ColorsApp.purple.withOpacity(0.5),
                      child: Text(
                        Strings.next,
                        style: TextStyle(
                            fontSize: 14.0, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        if (_.availableFields.isNotEmpty) _.toSecondStep();
                      },
                    ),
                  )
                ],
              ),
            )));
  }
}
