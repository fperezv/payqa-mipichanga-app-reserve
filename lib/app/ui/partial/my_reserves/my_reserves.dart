import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/dialog/rating/delegate/rating.dialog.delegate.dart';
import 'package:mi_pichanga/app/ui/partial/my_reserves/my_reserves.presenter.dart';
import 'package:mi_pichanga/app/ui/partial/my_reserves/my_reserves.view.dart';
import 'package:mi_pichanga/app/ui/row/myreserves/delegate/my_reserves.row.delegate.dart';
import 'package:mi_pichanga/app/ui/row/myreserves/my_reserves.row.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/reserve.response.dart';
import 'package:mi_pichanga/domain/repository/reserve.repository.dart';
import 'package:mi_pichanga/main.dart';

class MyReservesPartial extends StatefulWidget {
  int index;

  MyReservesPartial({this.index});

  @override
  _MyReservesPartialState createState() => _MyReservesPartialState();
}

class _MyReservesPartialState extends State<MyReservesPartial>
    implements MyReservesView, MyReservesRowDelegate, RatingDialogDelegate {
  bool isLoading = false;
  bool isWasInitiate = false;
  bool loadMoreData = false;
  List<ReserveResponse> _reserveList;
  MyReservesPresenter _myReservePresenter;

  @override
  void initState() {
    super.initState();
    _reserveList = [];

    _myReservePresenter =
        MyReservesPresenter(reserveRepository: ReserveRepository());
    _myReservePresenter.view = this;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.index == 2) {
      if (!isWasInitiate) {
        _myReservePresenter.listReserves();
        isWasInitiate = true;
      }
    }
  }

  @override
  void didUpdateWidget(covariant MyReservesPartial oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.index == 2) {
      if (!isWasInitiate) {
        _myReservePresenter.listReserves();
        isWasInitiate = true;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return new Scaffold(
        body: Scaffold(
      backgroundColor: ColorsApp.ultraLightPurple,
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Expanded(
              child: NotificationListener<ScrollNotification>(
                child: RefreshIndicator(
                  color: ColorsApp.purple,
                  key: _myReservePresenter.refreshIndicatorKey,
                  onRefresh: _myReservePresenter.refreshListReserves,
                  child: ListView.builder(
                      itemCount: _reserveList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return MyReservesRow(
                            myReserve: _reserveList[index],
                            myReservesRowDelegate: this);
                      }),
                ),
                onNotification: (ScrollNotification scrollInfo) {
                  if (!isLoading &&
                      scrollInfo.metrics.pixels ==
                          scrollInfo.metrics.maxScrollExtent &&
                      loadMoreData) {
                    _myReservePresenter.listReserves();
                    setState(() {
                      isLoading = true;
                    });
                  }
                  return;
                },
              ),
            ),
            Container(
              height: isLoading ? 50.0 : 0,
              color: Colors.transparent,
              child: Center(
                child: new CircularProgressIndicator(
                  valueColor:
                      AlwaysStoppedAnimation<Color>(ColorsApp.purple),
                ),
              ),
            )
          ],
        ),
      ),
    ));
  }

  @override
  hideLoading() {
    isLoading = false;
  }

  @override
  onError(String message) {
    DialogHelper.exit(context, Strings.slMyReserves, message);
  }

  @override
  onMyReserveList(List<ReserveResponse> reserveList) {
    setState(() {
      if (_myReservePresenter.page == 0) {
        _reserveList = reserveList;
      } else {
        _reserveList += reserveList;
      }

      if (reserveList.length > 9) {
        loadMoreData = true;
        _myReservePresenter.page += 1;
      } else {
        loadMoreData = false;
      }

      for (var reserve in _reserveList) {
        if (!reserve.rated &&
            (DateTime.now().millisecondsSinceEpoch +
                    int.parse(DateTime.now().timeZoneName) * 3600000) >
                dateStrToMilliseconds(reserve.date, reserve.hour) &&
            reserve.status == 1) {
          DialogHelper.rating(context, reserve.field.name,
              millisecondsToDate(reserve.date), reserve.id, reserve.field.id, this);
        }
      }
    });
  }

  @override
  showLoading() {}

  @override
  onSuccessCancel(ReserveResponse reserve) {
    _myReservePresenter.refreshListReserves();
    if (reserve.status == 4) {
      DialogHelper.exit(
          context, Strings.slCancellation, Strings.reserveCancelMessageAfter,
          psImage: Resources.error);
    } else if (reserve.status == 3) {
      DialogHelper.cancel(context, Strings.reserveCancelMessageBefore);
    }
  }

  @override
  onCancel(ReserveResponse reserve) {
    _myReservePresenter.cancelReserve(reserve.id);
  }

  int dateStrToMilliseconds(String d, String hour) {
    var date = DateTime.parse(d);
    return DateFormat("yyyy-MM-dd hh:mm:ss")
            .parse(DateFormat("yyyy-MM-dd").format(date) +
                " " +
                hour.substring(hour.length - 8))
            .millisecondsSinceEpoch +
        int.parse(DateTime.now().timeZoneName) * 3600000;
  }

  String millisecondsToDate(String d) {
    var date = DateTime.parse(d);
    var formattedDate = DateFormat.yMMMd("es_PE").format(date);
    var formattedDayWeek = DateFormat.E("es_PE").format(date);

    return formattedDate != null
        ? formattedDayWeek[0].toUpperCase() +
            formattedDayWeek.substring(1) +
            " " +
            formattedDate
        : "";
  }

  @override
  updateMyReserves() {
    _myReservePresenter.refreshListReserves();
  }

  @override
  onNoContent() async {
    var result =
        await DialogHelper.exit(context, Strings.error, Strings.sessionExpired);
    if (result == true) {
      MiPichanga.logout(context);
    }
  }
}
