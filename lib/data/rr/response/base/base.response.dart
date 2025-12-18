class BaseResponse<E> {
  String status;
  String message;
  dynamic data;

  BaseResponse({this.status, this.message, this.data});

  factory BaseResponse.fromJson(Map<String, dynamic> json) {
    return BaseResponse(
        status: json["status"], message: json["message"], data: json["data"]);
  }
}
