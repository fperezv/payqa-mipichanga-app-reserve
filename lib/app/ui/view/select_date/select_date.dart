import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/view/field_favorite_detail/field_favorite_detail.dart';
import 'package:mi_pichanga/app/ui/view/select_date/select_date.presenter.dart';
import 'package:mi_pichanga/app/ui/view/select_date/select_date.view.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/domain/repository/schedule.repository.dart';
import 'package:mi_pichanga/main.dart';

abstract class SelectedDateDelegate {
  onSelectedDate(String date, String stringDate, List<String> hours);
}

class SelectDatePage extends StatefulWidget {
  int id;
  SelectedDateDelegate delegate;
  String title;

  SelectDatePage({this.id, this.delegate, this.title});

  static Route<dynamic> route(int id, SelectedDateDelegate delegate, String title) =>
      MaterialPageRoute(
          builder: (context) => SelectDatePage(id: id, delegate: delegate, title: title));

  @override
  _SelectDatePageState createState() => _SelectDatePageState();
}

class _SelectDatePageState extends State<SelectDatePage>
    implements SelectDateView {
  String selectedDate;
  String selectedDateFormatyyyymmdd;
  String selectedDayWeek;
  String selectedHour;
  List<String> availableHours = [];
  List<String> selectedHours = [];
  SelectDatePresenter _selectDatePresenter;

  @override
  void initState() {
    super.initState();

    _selectDatePresenter =
        SelectDatePresenter(scheduleRepository: ScheduleRepository());
    _selectDatePresenter.view = this;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsApp.ultraLightPurple,
      appBar: appBarSelectDate(context, widget.title),
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.only(left: 40, right: 40, top: 40),
          child: Column(
            children: <Widget>[
              Container(
                width: double.infinity,
                height: 50,
                child: FlatButton(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0)),
                  textColor: selectedDate != null ? Colors.black : Colors.grey,
                  color: Colors.white,
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(Resources.calendar, width: 22, height: 22),
                        Text(
                          selectedDate != null
                              ? selectedDayWeek + " " + selectedDate
                              : Strings.selectDate,
                          style: TextStyle(
                              fontSize: 14.0, fontWeight: FontWeight.bold),
                        ),
                        Image.asset(Resources.back_reverse_purple,
                            width: 10, height: 20)
                      ]),
                  onPressed: () {
                    selectDate();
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
                        selectedHour != null ? Colors.black : Colors.grey,
                    color: Colors.white,
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(Resources.clock, width: 22, height: 22),
                          Text(
                            selectedHour != null
                                ? selectedHour
                                : Strings.selectHour,
                            style: TextStyle(
                                fontSize: 14.0, fontWeight: FontWeight.bold),
                          ),
                          Image.asset(Resources.back_reverse_purple,
                              width: 10, height: 22)
                        ]),
                    onPressed: () {
                      if (availableHours.isNotEmpty)
                        DialogHelper.availableHours(context, availableHours,
                            (selectedHours) {
                          if (selectedHours.isNotEmpty)
                            parseRangeDate(selectedHours);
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
                  color: selectedHours.isNotEmpty
                      ? ColorsApp.purple
                      : ColorsApp.purple.withOpacity(0.5),
                  child: Text(
                    Strings.ok,
                    style:
                        TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold),
                  ),
                  onPressed: () {
                    if (selectedHours.isNotEmpty) {
                      widget.delegate.onSelectedDate(
                          selectedDateFormatyyyymmdd,
                          selectedDayWeek +
                              " " +
                              selectedDate +
                              " " +
                              selectedHour,
                          selectedHours);
                      Navigator.pop(context);
                    }
                    //widget.onSelected(DateFormat.yMMMd("es_PE").parse(selectedDate).millisecondsSinceEpoch, selectedHours);
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Future<void> selectDate() async {
    final DateTime d = await showDatePicker(
      context: context,
      locale: Locale('es', Strings.countryCodePeru),
      initialDate: selectedDate == null
          ? DateTime.now()
          : DateFormat.yMMMd("es_PE").parse(selectedDate),
      firstDate: DateTime.now(),
      lastDate: DateTime(2050),
      builder: (context, child) {
        return Theme(
            child: child,
            data: Theme.of(context).copyWith(
              colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: Colors.black), // This will change to light theme.
            ));
      },
    );
    if (d != null) selectedDate = (DateFormat.yMMMd("es_PE").format(d));
    selectedDateFormatyyyymmdd = DateFormat("yyyy-MM-dd").format(d);
    selectedDayWeek = DateFormat.E("es_PE").format(d);
    selectedHours = [];
    availableHours = [];
    selectedHour = null;
    if (DateFormat.yMMMd("es_PE").format(DateTime.now()) ==
        DateFormat.yMMMd("es_PE").format(d)) {
      final date = DateTime.now().year.toString() +
          (DateTime.now().month.toString().length == 1
              ? "0" + DateTime.now().month.toString()
              : DateTime.now().month.toString()) +
          (DateTime.now().day.toString().length == 1
              ? "0" + DateTime.now().day.toString()
              : DateTime.now().day.toString()) +
          (DateTime.now().hour.toString().length == 1
              ? "0" + DateTime.now().hour.toString()
              : DateTime.now().hour.toString()) +
          (DateTime.now().minute.toString().length == 1
              ? "0" + DateTime.now().minute.toString()
              : DateTime.now().minute.toString());
      _selectDatePresenter.listAvailableHoursByField(
          int.parse(date), widget.id);
    } else {
      final dateParse = DateFormat.yMMMd("es_PE").parse(selectedDate);
      final date = dateParse.year.toString() +
          (dateParse.month.toString().length == 1
              ? "0" + dateParse.month.toString()
              : dateParse.month.toString()) +
          (dateParse.day.toString().length == 1
              ? "0" + dateParse.day.toString()
              : dateParse.day.toString()) +
          (dateParse.hour.toString().length == 1
              ? "0" + dateParse.hour.toString()
              : dateParse.hour.toString()) +
          (dateParse.minute.toString().length == 1
              ? "0" + dateParse.minute.toString()
              : dateParse.minute.toString());
      _selectDatePresenter.listAvailableHoursByField(
          int.parse(date), widget.id);
    }

    setState(() {});
  }

  parseRangeDate(List<String> selectedHours) {
    List<int> _hours = [];

    selectedHours.forEach((hour) {
      _hours.add(int.parse(hour[0] + hour[1]));
    });

    setState(() {
      this.selectedHours = selectedHours;
    });

    selectedHour = '${_hours.reduce(min) < 10 ? '0' : ''}${_hours.reduce(min)}:00 hrs - ${_hours.reduce(max) + 1 < 10 ? '0' : ''}${_hours.reduce(max) == 23 ? '00' : _hours.reduce(max) + 1}:00 hrs';
  }

  @override
  hideLoading() {}

  @override
  onAvailableHours(List<String> hours) {}

  @override
  onAvailableHoursByField(List<String> hours) {
    setState(() {
      availableHours = hours;
    });
  }

  @override
  onError(String message) {}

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

Widget appBarSelectDate(BuildContext context, String title) {
  return AppBar(
      centerTitle: true,
      automaticallyImplyLeading: true,
      title: Text(title,
          style: TextStyle(fontSize: 17.0, fontWeight: FontWeight.bold)),
      backgroundColor: Colors.black);
}