class BaseException {
  int code;
  String message;
  String key;

  BaseException({this.code, this.message, this.key});

  factory BaseException.fromJson(dynamic json) {
    return BaseException(
        message: json['message'] != null ? json['message'] : "", code: json['code'] != null ? json['code'] : 0, key: json['key'] != null ? json['key'] : "" );
  }
}
