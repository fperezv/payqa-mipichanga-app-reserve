import 'dart:convert';

import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/request/base.request.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/base/base.response.dart';
import 'package:http/http.dart' as http;

import 'rr/response/base/base.exception.dart';

class HttpResponse {
  static const headers = {'Content-Type': 'application/json'};

  //GET METHOD
  static get(String url, Function(dynamic) onSuccess, Function() onNotContent,
      Function(dynamic) onError) async {
    await http.get(url, headers: headers).then((data) {
      print("Get");
      print(data.statusCode);
      print(url);
      print(data.body);

      switch (data.statusCode) {
        case 200:
          if (data.body != null) {
            onSuccess(json.decode(utf8.decode(data.bodyBytes)));
          }
          break;
        case 502:
          final baseException =
              BaseException(code: null, message: "Bad Gateway 502", key: "");
          onError(baseException);
          break;
        default:
          if (data.body != null) {
            if (data.body.isEmpty) {
              if (data.statusCode == 204) {
                onNotContent();
              }
            } else {
              try {
                onError(BaseException.fromJson(
                    json.decode(utf8.decode(data.bodyBytes))));
              } catch (e) {
                final baseException = BaseException(
                    code: null,
                    message:
                        "Ocurrió un error\n Estatus code: ${data.statusCode}",
                    key: "");
                onError(baseException);
              }
            }
          }
          break;
      }
    }).catchError((error) {
      final baseException =
          BaseException(code: null, message: error.toString());
      onError(baseException);
    });
  }

  //POST METHOD
  static post(BaseRequest request, String url, Function(dynamic) onSuccess,
      Function(dynamic) onError) async {
    await http
        .post(url, headers: headers, body: json.encode(request.toJson()))
        .then((data) {
      print("Post");
      print(data.statusCode);
      print(url);
      print(json.encode(request.toJson()));
      print(data.body);

      switch (data.statusCode) {
        case 200:
          if (data.body != null) {
            onSuccess(json.decode(utf8.decode(data.bodyBytes)));
          }
          break;
        case 502:
          final baseException =
              BaseException(code: null, message: "Bad Gateway 502", key: "");
          onError(baseException);
          break;
        default:
          if (data.body != null) {
            try {
              onError(BaseException.fromJson(
                  json.decode(utf8.decode(data.bodyBytes))));
            } catch (e) {
              final baseException = BaseException(
                  code: null,
                  message:
                      "Ocurrió un error\n Estatus code: ${data.statusCode}",
                  key: "");
              onError(baseException);
            }
          }
          break;
      }
    }).catchError((error) {
      print(error.toString());
      final baseException =
          BaseException(code: null, message: error.toString(), key: "");
      onError(baseException);
    });
  }

  //POST METHOD 202
  static post202(
      BaseRequest request,
      String url,
      Function(dynamic) onSuccess,
      Function(BaseException) onError,
      String message) async {
    await http
        .post(url,
            headers: headers,
            body: request != null ? json.encode(request.toJson()) : null)
        .then((data) {
      print("Post202");
      print(data.statusCode);
      print(url);
      print(request != null ? json.encode(request.toJson()) : null);
      print(data.body);

      switch (data.statusCode) {
        case 202:
          if (data.body != null && data.body.isNotEmpty) {
            onSuccess(json.decode(utf8.decode(data.bodyBytes)));
          } else {
            onSuccess(data.statusCode);
          }
          break;
        case 204:
          final baseException = BaseException(
              message: message ?? Strings.errorOcurred, code: null);
          onError(baseException);
          break;
        case 502:
          final baseException =
              BaseException(code: null, message: "Bad Gateway 502", key: "");
          onError(baseException);
          break;
        default:
          final baseException =
              BaseException(message: Strings.errorOcurred, code: null);
          onError(baseException);
          break;
      }
    }).catchError((error) {
      final baseException =
          BaseException(code: null, message: error.toString());
      onError(baseException);
    });
  }

  //PUT METHOD
  static put(BaseRequest request, String url, Function(dynamic) onSuccess,
      Function(BaseException) onError) async {
    await http
        .put(url, headers: headers, body: json.encode(request.toJson()))
        .then((data) {
      print("Put");
      print(data.statusCode);
      print(url);
      print(json.encode(request.toJson()));
      print(data.body);

      switch (data.statusCode) {
        case 200:
          if (data.body != null) {
            onSuccess(json.decode(utf8.decode(data.bodyBytes)));
          }
          break;
        case 502:
          final baseException =
              BaseException(code: null, message: "Bad Gateway 502", key: "");
          onError(baseException);
          break;
        default:
          if (data.body != null) {
            try {
              onError(BaseException.fromJson(
                  json.decode(utf8.decode(data.bodyBytes))));
            } catch (e) {
              final baseException = BaseException(
                  code: null,
                  message:
                      "Ocurrió un error\n Estatus code: ${data.statusCode}",
                  key: "");
              onError(baseException);
            }
          }
          break;
      }
    }).catchError((error) {
      final baseException =
          BaseException(code: null, message: error.toString());
      onError(baseException);
    });
  }

  //PATCH202 METHOD
  static patch200(BaseRequest request, String url, Function() onSuccess,
      Function(BaseException) onError, String message) async {
    await http
        .patch(url,
            headers: headers,
            body: request != null ? json.encode(request.toJson()) : null)
        .then((data) {
      print("Post200");
      print(data.statusCode);
      print(url);
      print(json.encode(request.toJson()));
      print(data.body);

      switch (data.statusCode) {
        case 200:
          onSuccess();
          break;
        case 502:
          final baseException =
              BaseException(code: null, message: "Bad Gateway 502", key: "");
          onError(baseException);
          break;
        default:
          final baseException = BaseException(
              message: message ?? Strings.errorOcurred, code: null);
          onError(baseException);
          break;
      }
    }).catchError((error) {
      final baseException =
          BaseException(code: null, message: error.toString());
      onError(baseException);
    });
  }

  //PATCH202 METHOD
  static patch202(BaseRequest request, String url, Function() onSuccess,
      Function(BaseException) onError, String message) async {
    await http
        .patch(url,
            headers: headers,
            body: request != null ? json.encode(request.toJson()) : null)
        .then((data) {
      print("Patch202");
      print(data.statusCode);
      print(url);
      print(request != null ? json.encode(request.toJson()) : null);
      print(data.body);

      switch (data.statusCode) {
        case 202:
          onSuccess();
          break;
        case 502:
          final baseException =
              BaseException(code: null, message: "Bad Gateway 502", key: "");
          onError(baseException);
          break;
        default:
          if (data.body != null) {
            onError(json.decode(utf8.decode(data.bodyBytes)));
          }
          break;
      }
    }).catchError((error) {
      final baseException =
          BaseException(code: null, message: error.toString());
      onError(baseException);
    });
  }

  //GET METHOD
  static validateDni(String dni) async {
    bool isValid = false;

    await http
        .get("https://consulta.payqa.dev/api/v1/dni/$dni?token=payqa")
        .then((data) async {
      print("Get");
      print(data.statusCode);
      print("https://consulta.payqa.dev/api/v1/dni/$dni?token=payqa");
      print(data.body);

      switch (data.statusCode) {
        case 200:
          isValid = true;
          break;
        default:
          isValid = false;
      }
    }).catchError((error) async {
      isValid = false;
    });

    return isValid;
  }
}
