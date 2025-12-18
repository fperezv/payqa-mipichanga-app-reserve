import 'package:mi_pichanga/data/database/db.dart';
import 'package:mi_pichanga/data/rr/response/app_information.response.dart';

class AppInformationModel {
  String affiliate;
  String cancel;
  String contact;
  String politic;
  String terms;

  AppInformationModel(
      {this.affiliate, this.cancel, this.contact, this.politic, this.terms});

  factory AppInformationModel.fromJson(dynamic json) {
    return AppInformationModel(
        affiliate: json['affiliate'],
        cancel: json['cancel'],
        contact: json['contact'],
        politic: json['politic'],
        terms: json['terms']);
  }

  Map<String, dynamic> toJson() => {
        'affiliate': affiliate,
        'cancel': cancel,
        'contact': contact,
        'politic': politic,
        'terms': terms
      };

  static newAppInfo(AppInformationResponse appInfo) async {
    final db = await DBProvider.db.database;

    var res = await db.rawInsert('''
      INSERT INTO info(
      affiliate,
      cancel,
      contact,
      politic,
      terms
      ) VALUES (?, ?, ?, ?, ?)
    ''', [
      appInfo.affiliate,
      appInfo.cancel,
      appInfo.contact,
      appInfo.politic,
      appInfo.terms
    ]);

    return res;
  }

  static update(AppInformationResponse appInfo) async {
    final db = await DBProvider.db.database;

    await db.update('info', appInfo.toJson());
  }

  static Future<AppInformationModel> getCurrentInfo() async {
    final db = await DBProvider.db.database;

    var res = await db.query('info');

    if (res.length == 0) {
      return null;
    } else {
      var resMap = res[0];
      return resMap.isNotEmpty
          ? AppInformationModel(
              terms: resMap['terms'],
              politic: resMap['politic'],
              contact: resMap['contact'],
              cancel: resMap['cancel'],
              affiliate: resMap['affiliate'])
          : Null;
    }
  }

  static Future<String> getContactInfo() async {
    final db = await DBProvider.db.database;

    var res = await db.query('info');

    if (res.length == 0) {
      return null;
    } else {
      var resMap = res[0];
      return resMap.isNotEmpty ? resMap['contact'] : "";
    }
  }

  static Future<String> getCancelInfo() async {
    final db = await DBProvider.db.database;

    var res = await db.query('info');

    if (res.length == 0) {
      return null;
    } else {
      var resMap = res[0];
      return resMap.isNotEmpty ? resMap['cancel'] : "";
    }
  }

  static Future<String> getAffiliateInfo() async {
    final db = await DBProvider.db.database;

    var res = await db.query('info');

    if (res.length == 0) {
      return null;
    } else {
      var resMap = res[0];
      return resMap.isNotEmpty ? resMap['affiliate'] : "";
    }
  }

  static Future<String> getTermsInfo() async {
    final db = await DBProvider.db.database;

    var res = await db.query('info');

    if (res.length == 0) {
      return null;
    } else {
      var resMap = res[0];
      return resMap.isNotEmpty ? resMap['terms'] : "";
    }
  }

  static Future<String> getPoliticInfo() async {
    final db = await DBProvider.db.database;

    var res = await db.query('info');

    if (res.length == 0) {
      return null;
    } else {
      var resMap = res[0];
      return resMap.isNotEmpty ? resMap['politic'] : "";
    }
  }

  static saveOrUpdate(AppInformationResponse appInfo) async {
    final db = await DBProvider.db.database;

    var res = await db.query('info');

    if (res.length == 0) {
      newAppInfo(appInfo);
    } else {
      update(appInfo);
    }
  }

  static deleteAppInfo() async {
    var dbClient = await DBProvider.db.database;
    await dbClient.rawDelete('DELETE FROM info');
  }
}
