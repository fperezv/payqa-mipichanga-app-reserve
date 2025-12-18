import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mi_pichanga/app/ui/partial/my_reserves/information/my_reserves_information.dart';
import 'package:mi_pichanga/app/ui/view/field_detail/information/field_information_detail.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/reserve.response.dart';
import 'package:auto_size_text/auto_size_text.dart';

import 'delegate/my_reserves.row.delegate.dart';

class MyReservesRow extends StatelessWidget {
  ReserveResponse myReserve;
  MyReservesRowDelegate myReservesRowDelegate;

  MyReservesRow({this.myReserve, this.myReservesRowDelegate}) {
    this.myReservesRowDelegate = myReservesRowDelegate;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                    //alignment: Alignment.topLeft,
                    margin: EdgeInsets.only(top: 15, bottom: 15, left: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dateStrToMilliseconds(myReserve.date),
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.bold),
                        ),
                        Text(
                            DateFormat("hh:mm").format(DateFormat("hh:mm:ss")
                                    .parse(myReserve.hour.substring(0, 8))) +
                                (int.parse(myReserve.hour.substring(0, 2)) < 12
                                    ? ' a.m.'
                                    : ' p.m.') +
                                " - " +
                                DateFormat("hh:mm").format(DateFormat("hh:mm").parse(myReserve
                                    .hour
                                    .substring(myReserve.hour.length - 8))) +
                                (int.parse(myReserve.hour.substring(
                                            myReserve.hour.length - 8, myReserve.hour.length - 6)) <
                                        12
                                    ? ' a.m.'
                                    : ' p.m.'),
                            textAlign: TextAlign.start,
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        Text(myReserve.field.name, textAlign: TextAlign.start),
                        Text(myReserve.field.location.name,
                            textAlign: TextAlign.start),
                        Text(myReserve.field.location.district.name,
                            textAlign: TextAlign.start),
                        Text(
                            (myReserve.field.division.quantity ~/ 2)
                                    .toString() +
                                " x " +
                                (myReserve.field.division.quantity ~/ 2)
                                    .toString(),
                            textAlign: TextAlign.start),
                        Text(
                            Strings.solesSymbol +
                                "${myReserve.price.toStringAsFixed(2)}",
                            textAlign: TextAlign.start,
                            style: TextStyle(
                                fontSize: 15, fontWeight: FontWeight.bold))
                      ],
                    )),
              ),
              Expanded(
                flex: 1,
                child: cancelButton(myReserve.status == 1 &&
                    (DateTime.now().millisecondsSinceEpoch +
                            int.parse(DateTime.now().timeZoneName) * 3600000) <
                        dateToMilliseconds(myReserve.date, myReserve.hour)),
              ),
              Visibility(
                  visible: myReserve.field != null,
                  child: GestureDetector(
                    child: Container(
                        margin: EdgeInsets.only(left: 20, right: 20),
                        child: Image.asset(Resources.plus,
                            height: 30, width: 30)
                    ),
                    onTap: () {
                      //DialogHelper.toReserveDetail(context, fieldDetail);
                      Navigator.push(context, MyReservesInformationPage.route(myReserve.field));
                    },
                  )
              )
            ],
          ),
          Container(
            color: Colors.grey,
            height: 0.3,
          )
        ],
      ),
    );
  }

  int dateToMilliseconds(String d, String hour) {
    var date = DateTime.parse(d);
    return DateFormat("yyyy-MM-dd hh:mm:ss")
            .parse(DateFormat("yyyy-MM-dd").format(date) +
                " " +
                hour.substring(0, 8))
            .millisecondsSinceEpoch +
        int.parse(DateTime.now().timeZoneName) * 3600000;
  }

  Visibility cancelButton(bool _visibility) {
    return Visibility(
        visible: _visibility,
        child: Container(
            margin: EdgeInsets.only(top: 15, bottom: 15, right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                FlatButton(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    side: BorderSide(color: ColorsApp.purple, width: 2),
                  ),
                  textColor: ColorsApp.purple,
                  color: Colors.transparent,
                  child: AutoSizeText(
                    Strings.clCancel,
                    style:
                        TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold),
                    maxLines: 1,
                    minFontSize: 10.0,
                  ),
                  onPressed: () {
                    myReservesRowDelegate.onCancel(myReserve);
                  },
                )
              ],
            )));
  }

  String dateStrToMilliseconds(String d) {
    var date = DateTime.parse(d);
    var formattedDate = DateFormat.yMMMd("es_PE").format(date);
    var formattedDayWeek = DateFormat.E("es_PE").format(date);

    return formattedDate != null ? formattedDayWeek + " " + formattedDate : "";
  }
}
