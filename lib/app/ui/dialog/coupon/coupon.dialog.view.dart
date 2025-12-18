import 'package:mi_pichanga/app/ui/view/base/default.view.dart';
import 'package:mi_pichanga/data/rr/response/coupon.response.dart';

abstract class CouponDialogView extends DefaultView {
  onSuccessCode(CouponResponse coupon);
  onCouponDontExist();
}