import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mi_pichanga/app/ui/partial/reserve/reserve.controller.dart';
import 'package:mi_pichanga/app/ui/row/field.row.dart';
import 'package:mi_pichanga/app/ui/view/field_detail/field_detail.dart';

class ReserveList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ReserveController>(
      id: 'fieldList',
      builder: (_) => Visibility(
        visible: true,
        child: Expanded(
          child: Container(
              margin: EdgeInsets.only(top: 10),
              child: ListView.builder(
                  itemCount: _.filterFields.length,
                  itemBuilder: (BuildContext context, int index) {
                    return GestureDetector(
                        child: FieldRow(field: _.filterFields[index]),
                        onTap: () {
                          var stringDate = _.selectedDayWeek +
                              " " +
                              _.selectedDate +
                              " " +
                              _.selectedHour;
                          Navigator.push(
                              context,
                              FieldDetailPage.route(
                                  _.filterFields[index],
                                  stringDate,
                                  _.selectedHours,
                                  _.selectedDateFormatyyyyMMdd));
                        });
                  })),
        ),
      ),
    );
  }
}
