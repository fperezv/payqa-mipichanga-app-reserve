import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/partial/reserve/reserve.presenter.dart';
import 'package:mi_pichanga/app/ui/partial/reserve/reserve.view.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/district.response.dart';
import 'package:mi_pichanga/data/rr/response/division.response.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';
import 'package:mi_pichanga/domain/repository/field.repository.dart';
import 'package:mi_pichanga/domain/repository/schedule.repository.dart';
import 'package:mi_pichanga/main.dart';

import '../../dialog/dialog_helper.dart';

class ReserveController extends GetxController implements ReserveView {
  String selectedDateFormatyyyyMMdd;
  String selectedDate;
  String selectedDayWeek;
  String selectedHour;
  String selectedDistrict;
  String selectedPlayers;
  bool activeFirstStep = true;
  bool activeSecondStep = false;
  bool activeThirdStep = false;
  bool activeList = false;
  List<FieldResponse> availableFields = [];
  List<String> availableHours = [];
  List<DistrictResponse> districts = [];
  List<DivisionResponse> players = [];
  List<FieldResponse> filterFields = [];
  List<FieldResponse> filterByDistricts = [];
  List<String> selectedHours;
  ReservePresenter reservePresenter;
  BuildContext context;

  ReserveController({this.context});

  @override
  void onInit() {
    super.onInit();

    reservePresenter = ReservePresenter(
        scheduleRepository: ScheduleRepository(),
        fieldRepository: FieldRepository());
    reservePresenter.view = this;
  }

  Future<void> selectDate() async {
    final DateTime d = await showDatePicker(
      context: context,
      locale: Locale('es', 'PE'),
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
    selectedDateFormatyyyyMMdd = DateFormat("yyyy-MM-dd").format(d);
    selectedDayWeek = DateFormat.E("es_PE").format(d);
    availableHours = [];
    availableFields = [];
    filterFields = [];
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
      reservePresenter.listAvailableHours(int.parse(date));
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
      reservePresenter.listAvailableHours(int.parse(date));
    }
    update();
  }

  parseRangeDate(List<String> selectedHours) {
    List<int> _hours = [];
    List<String> _selectedHours = [];
    
    this.selectedHours = selectedHours;
    
    selectedHours.forEach((hour) {
      _hours.add(int.parse(hour[0] + hour[1]));
      _selectedHours.add(hour.replaceAll(' hrs', ''));
    });

    //reservePresenter.listAvailable(DateFormat.yMMMd("es_PE").parse(selectedDate).millisecondsSinceEpoch,_selectedHours);
    reservePresenter.listAvailable(selectedDateFormatyyyyMMdd.replaceAll("-", "") ,
        _selectedHours);

    selectedHour =
        '${_hours.reduce(min) < 10 ? '0' : ''}${_hours.reduce(min)}:00 hrs - ${_hours.reduce(max) + 1 < 10 ? '0' : ''}${_hours.reduce(max) == 23 ? '00' : _hours.reduce(max) + 1}:00 hrs';

    update();
  }

  void filterByDistrict(List<String> districts) {
    filterFields = [];
    filterByDistricts = [];

    for (var f in availableFields) {
      for (var d in districts) {
        if (f.location.district.name == d) {
          filterFields.add(f);
          filterByDistricts.add(f);
        }
      }
    }
    players = filterByDistricts.map((e) => e.division).toList();
    update();
  }

  void filterByPlayers(List<String> players) {
    filterFields = [];

    for (var f in filterByDistricts) {
      for (var p in players) {
        if (f.division.name == p) {
          filterFields.add(f);
        }
      }
    }

    update();
  }

  String listToString(List<String> list) {
    var str = "";

    for (var l in list) {
      str += "$l, ";
    }

    return str;
  }

  void toFirstStep() {
    activeFirstStep = true;
    activeSecondStep = false;
    activeThirdStep = false;
    selectedDistrict = null;
    filterFields = availableFields;
    filterByDistricts = [];
    update();
  }

  void toSecondStep() {
    activeSecondStep = true;
    activeFirstStep = false;
    activeThirdStep = false;
    selectedPlayers = null;
    filterFields =
        filterByDistricts.isEmpty ? availableFields : filterByDistricts;
    update();
  }

  void toThirdStep() {
    activeThirdStep = true;
    activeSecondStep = false;
    activeFirstStep = false;
    update();
  }

  @override
  onAvailable(List<FieldResponse> fieldResponse) {
    availableFields = fieldResponse;
    filterFields = fieldResponse;
    districts = fieldResponse.map((e) => e.location.district).toList();
    update();
  }

  @override
  onAvailableHours(List<String> hours) {
    availableHours = hours;
    update();
  }

  @override
  onError(String message) {
    DialogHelper.exit(context, Strings.reserve, message);
  }

  @override
  showLoading() {}

  @override
  hideLoading() {}

  @override
  hideLoadingAvailableFields() {
    Navigator.of(context).pop(true);
  }

  @override
  showLoadingAvailableFields() {
    DialogHelper.loading(context);
  }

  @override
  onNoContent() async {
    var result =
        await DialogHelper.exit(context, Strings.error, Strings.sessionExpired);
    if (result == true) {
      MiPichanga.logout(context);
    }
  }
}
