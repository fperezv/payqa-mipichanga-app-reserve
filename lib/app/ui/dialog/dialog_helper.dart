import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/ui/dialog/cancel/cancel.dialog.dart';
import 'package:mi_pichanga/app/ui/dialog/coupon/coupon.dialog.dart';
import 'package:mi_pichanga/app/ui/dialog/district/districts.dialog.dart';
import 'package:mi_pichanga/app/ui/dialog/loading/loading.dialog.dart';
import 'package:mi_pichanga/app/ui/dialog/loading/verify_loading.dialog.dart';
import 'package:mi_pichanga/app/ui/dialog/players/players.dialog.dart';
import 'package:mi_pichanga/app/ui/dialog/politic/politic.dialog.dart';
import 'package:mi_pichanga/app/ui/dialog/rating/rating.dialog.dart';
import 'package:mi_pichanga/app/ui/dialog/reserve/reserve.dialog.dart';
import 'package:mi_pichanga/app/ui/dialog/reserve/detail/reserve_detail.dialog.dart';
import 'package:mi_pichanga/app/ui/dialog/security/security.dialog.dart';
import 'package:mi_pichanga/app/ui/dialog/terms/terms.dialog.dart';
import 'package:mi_pichanga/app/ui/dialog/update_profile/update_profile.dialog.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/coupon.response.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';
import 'confirm/exit_confirm.dialog.dart';
import 'date/available_hours.dialog.dart';
import 'field_list/field_list.dialog.dart';

class DialogHelper {

  static exit(context, psTitle, psDescription, {psImage, completion}) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: false,
      builder: (context) => ExitConfirmDialog(psTitle, psDescription, psImage, completion));

  static security(context, psTitle, psDescription) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: false,
      builder: (context) => SecurityDialog(psTitle, psDescription));

  static terms(context, psTitle, psDescription) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: false,
      builder: (context) => TermsDialog(psTitle, psDescription));

  static politic(context, psTitle, psDescription) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: false,
      builder: (context) => PoliticDialog(psTitle, psDescription));

  static loading(context) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: false,
      builder: (context) => WillPopScope(
        onWillPop: () async => false,
        child: BaseLoadingPage()
      ));

  static verifyLoading(context) => showDialog(
      context: context,
      barrierColor: ColorsApp.ultraLightPurple,
      barrierDismissible: false,
      builder: (context) => WillPopScope(
          onWillPop: () async => false,
          child: VerifyLoadingPage()
      ));

  static availableHours(context, hours, onSelected(List<String> selectedHours)) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: false,
      builder: (context) => AvailableHoursDialog(title: Strings.selectHour, hours: hours, onSelected: (selectedHours) {
        onSelected(selectedHours);
      }));

  static districts(context, districts, onSelected(List<String> selectedDistricts)) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: false,
      builder: (context) => DistrictsDialog(title: Strings.selectDistrict, districts: districts, onSelected: (selectedDistricts) {
        onSelected(selectedDistricts);
      }));

  static players(context, players, onSelected(List<String> selectedPlayers)) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: false,
      builder: (context) => PlayersDialog(title: Strings.selectPlayers, players: players, onSelected: (selectedPlayers) {
        onSelected(selectedPlayers);
      }));

  static cancel(context, psDescription) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: false,
      builder: (context) => CancelDialog(psDescription));

  static toPay(context, reserveId, customerId, amount) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: false,
      builder: (context) => ReserveDialog(reserveId, customerId, amount));

  static rating(context, name, day, reserveId, fieldId, delegate) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: false,
      builder: (context) => RatingDialog(name, day, reserveId, fieldId, delegate));

  static toReserveDetail(context, field) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: false,
      builder: (context) => ReserveDetailDialog(field));
  
  static updateProfile(context, user, onSuccessUpdated()) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: false,
      builder: (context) => UpdateProfileDialog(onSuccessUpdated: onSuccessUpdated, user: user));

  static enterCoupon(context, onSuccessCode(CouponResponse c, double totalWithDiscount), totalAmount) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: false,
      builder: (context) => CouponDialog(onSuccessCode: onSuccessCode, totalAmount: totalAmount));

  static fieldList(context, fields, name, onSelectedField(FieldResponse f)) => showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      barrierDismissible: true,
      builder: (context) => FieldListDialog(fieldList: fields, onSelectedField: onSelectedField, name: name));

}
