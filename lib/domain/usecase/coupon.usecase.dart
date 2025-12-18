import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/coupon.response.dart';

abstract class CouponUseCase {
  findByCode(String code, Function(CouponResponse) onSuccess, Function(BaseException) onError, Function() onNotContent);
}