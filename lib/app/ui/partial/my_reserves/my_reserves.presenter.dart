import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/data/rr/request/cancel_reserve.request.dart';
import 'package:mi_pichanga/data/rr/request/paginate.request.dart';
import 'package:mi_pichanga/domain/repository/reserve.repository.dart';
import 'my_reserves.view.dart';

class MyReservesPresenter {
  ReserveRepository reserveRepository;
  MyReservesView view;
  int page = 0;
  int _pageSize = 10;
  final GlobalKey<RefreshIndicatorState> refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();

  MyReservesPresenter({this.reserveRepository});

  listReserves() async {
    view.showLoading();

    var paginateRequest = PaginateRequest(
        page: page, pageSize: _pageSize, params: {'customerId': await getId()});

    reserveRepository.listPaginate(
        paginateRequest,
        (pageReserveResponse) => {
              view.hideLoading(),
              view.onMyReserveList(pageReserveResponse.items)
            },
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)});
  }

  Future<Null> refreshListReserves() async {
    page = 0;

    refreshIndicatorKey.currentState.show();

    await Future.delayed(Duration(seconds: 1));

    var paginateRequest = PaginateRequest(
        page: 0, pageSize: _pageSize, params: {'customerId': await getId()});

    reserveRepository.listPaginate(
        paginateRequest,
        (pageReserveResponse) => {
              view.hideLoading(),
              view.onMyReserveList(pageReserveResponse.items)
            },
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)});
  }

  cancelReserve(int reserveId) async {
    view.showLoading();

    var cancelReserveRequest =
        CancelReserveRequest(reserveId: reserveId, userId: await getId());

    reserveRepository.cancel(
        cancelReserveRequest,
        (reserveResponse) =>
            {view.hideLoading(), view.onSuccessCancel(reserveResponse)},
        (baseException) =>
            {view.hideLoading(), view.onError(baseException.message)});
  }

  Future<int> getId() async {
    var id = await UserModel.getCurrentCustomerId();
    return id;
  }
}
