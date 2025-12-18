import 'package:mi_pichanga/app/utils/api_constants.dart';
import 'package:mi_pichanga/data/restbase.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/coupon.response.dart';
import 'package:mi_pichanga/domain/usecase/coupon.usecase.dart';

class CouponRepository implements CouponUseCase {
  @override
  findByCode(String code, Function(CouponResponse) onSuccess,
      Function(BaseException) onError, Function() onNotContent) {
    HttpResponse.get(
        ApiConstants.findByCodeCoupon(code),
        (response) => onSuccess(CouponResponse.fromJson(response)),
        () => onNotContent(),
        (baseException) => onError(baseException));
  }
}
