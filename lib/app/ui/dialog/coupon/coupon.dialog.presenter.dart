import 'package:mi_pichanga/domain/repository/coupon.repository.dart';

import 'coupon.dialog.view.dart';

class CouponDialogPresenter {
  CouponRepository couponRepository;
  CouponDialogView view;

  CouponDialogPresenter({this.couponRepository});

  findByCode(String code) {
    view.showLoading();

    couponRepository.findByCode(
        code,
        (coupon) => {view.hideLoading(), view.onSuccessCode(coupon)},
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)},
        () => {
              view.hideLoading(),
              view.onCouponDontExist()
            });
  }
}
