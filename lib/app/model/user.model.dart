import 'package:mi_pichanga/data/database/db.dart';

class UserModel {
  int id;
  String code;
  String password;
  String email;
  String name;
  String lastName;
  String phone;
  String documentNumber;
  int documentType;
  int idCustomer;
  int bornDate;
  String gender;
  String socialName;

  UserModel({this.id,
    this.code,
    this.password,
    this.email,
    this.name,
    this.lastName,
    this.phone,
    this.documentNumber,
    this.idCustomer,
    this.bornDate,
    this.gender,
    this.socialName,
    this.documentType});

  static newUser(UserModel userModel) async {
    final db = await DBProvider.db.database;

    var res = await db.rawInsert('''
      INSERT INTO users(
      id,
      code,
      password,
      email,
      name,
      last_name,
      phone,
      document_number,
      document_type,
      id_customer,
      gender,
      born_date,
      social_name
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    ''', [
      userModel.id,
      userModel.code,
      userModel.password,
      userModel.email,
      userModel.name,
      userModel.lastName,
      userModel.phone,
      userModel.documentNumber,
      userModel.documentType,
      userModel.idCustomer,
      userModel.gender,
      userModel.bornDate,
      userModel.socialName
    ]);

    return res;
  }

  static updateEmail(String email) async {
    final db = await DBProvider.db.database;

    //await db.update('users', customerResponse.toJson());
    await db.rawUpdate('''
    UPDATE users 
    SET email = ?
    ''', [email]);
  }

  static updateProfile(String name, String lastName, String document, int documentType, String phone, int bornDate, String gender) async {
    final db = await DBProvider.db.database;

    await db.rawUpdate('''
    UPDATE users 
    SET name = ?, last_name = ?, document_number = ?, document_type = ?, phone = ?, born_date = ?, gender = ?
    ''', [name, lastName, document, documentType, phone, bornDate, gender]);
  }

  static Future<UserModel> getCurrentUser() async {
    final db = await DBProvider.db.database;

    var res = await db.query('users');

    if (res.length == 0) {
      return null;
    } else {
      var resMap = res[0];
      return resMap.isNotEmpty
          ? UserModel(
          id: resMap['id'],
          name: resMap['name'],
          password: resMap['password'],
          email: resMap['email'],
          code: resMap['code'],
          idCustomer: resMap['id_customer'],
          gender: resMap['gender'],
          bornDate: resMap['born_date'],
          socialName: resMap['social_name'],
          documentNumber: resMap['document_number'],
          lastName: resMap['last_name'],
          phone: resMap['phone'],
          documentType: resMap['document_type'])
          : Null;
    }
  }

  static Future<int> getCurrentCustomerId() async {
    final db = await DBProvider.db.database;

    var res = await db.query('users');

    if (res.length == 0) {
      return null;
    } else {
      var resMap = res[0];
      return resMap.isNotEmpty ? resMap['id_customer'] : Null;
    }
  }

  static Future<int> getCurrentId() async {
    final db = await DBProvider.db.database;

    var res = await db.query('users');

    if (res.length == 0) {
      return null;
    } else {
      var resMap = res[0];
      return resMap.isNotEmpty ? resMap['id'] : Null;
    }
  }

  static Future<bool> isLoggedIn() async {
    var dbClient = await DBProvider.db.database;
    var res = await dbClient.query("users");
    return res.length > 0 ? true : false;
  }

  static deleteUser() async {
    var dbClient = await DBProvider.db.database;
    await dbClient.rawDelete('DELETE FROM users');
  }
}
