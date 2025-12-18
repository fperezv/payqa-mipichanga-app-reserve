import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/dialog/rating/rating.dialog.bloc.dart';
import 'package:mi_pichanga/app/ui/dialog/rating/rating.dialog.presenter.dart';
import 'package:mi_pichanga/app/ui/dialog/rating/rating.dialog.view.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/domain/repository/comment.repository.dart';
import 'package:mi_pichanga/domain/repository/rating.repository.dart';
import 'package:mi_pichanga/main.dart';

import 'delegate/rating.dialog.delegate.dart';

class RatingDialog extends StatelessWidget implements RatingDialogView {
  String name;
  String day;
  int fieldId;
  int reserveId;
  BuildContext context;
  double rating = 0.0;
  RatingDialogPresenter _dialogPresenter;
  RatingDialogDelegate ratingDialogDelegate;
  TextEditingController _commentController = TextEditingController();

  final ratingDialogBloc = RatingDialogBloc();

  RatingDialog(this.name, this.day, this.reserveId, this.fieldId, this.ratingDialogDelegate);

  @override
  Widget build(BuildContext context) {
    _dialogPresenter =
        RatingDialogPresenter(ratingRepository: RatingRepository(), commentRepository: CommentRepository());
    _dialogPresenter.view = this;

    this.context = context;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      elevation: 0,
      child: _buildChild(context, name, day),
    );
  }

  _buildChild(BuildContext context, String name, String day) => Container(
        decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.all(Radius.circular(10))),
        child: NotificationListener<OverscrollIndicatorNotification>(
          onNotification: (overscroll) {
            overscroll.disallowGlow();
            return null;
          },
          child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Stack(
                    alignment: Alignment.centerRight,
                    children: [
                      Container(
                        alignment: Alignment.center,
                        child: Padding(
                            padding: EdgeInsets.all(18.0),
                            child: Text(
                              Strings.rateField,
                              style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            )),
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color: Colors.black,
                            shape: BoxShape.rectangle,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(10))),
                      ),
                      StreamBuilder(
                        initialData: false,
                        stream: ratingDialogBloc.isRated,
                        builder: (context, snapshot) {
                          return Visibility(
                            visible: snapshot.data,
                            child: Padding(
                              padding: EdgeInsets.only(right: 18),
                              child: GestureDetector(
                                child: Image.asset(Resources.close, width: 15, height: 15),
                                onTap: () {
                                  ratingDialogBloc.dispose();
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                          );
                        }
                      )
                    ],
                  ),
                  Container(
                      margin: EdgeInsets.all(20),
                      child: Column(
                        children: <Widget>[
                          Container(
                            margin: EdgeInsets.only(left: 20, right: 20, bottom: 20),
                            child: Image.asset(Resources.vote_star,
                                height: 80, width: 80),
                          ),
                          Text(
                            Strings.likeExperienceField(name, day),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(10),
                          ),
                          Text(
                            Strings.leaveRating,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                            ),
                          )
                        ],
                      )),
                  Container(
                      width: double.infinity,
                      height: 50,
                      margin: EdgeInsets.fromLTRB(20, 0, 20, 20),
                      alignment: Alignment.center,
                      child: RatingBar.builder(
                        initialRating: 0,
                        minRating: 1,
                        direction: Axis.horizontal,
                        allowHalfRating: false,
                        itemCount: 5,
                        itemPadding: EdgeInsets.all(0),
                        itemBuilder: (context, _) => Icon(
                          Icons.star,
                          color: Colors.lightGreenAccent,
                        ),
                        onRatingUpdate: (rating) {
                          /*_dialogPresenter.registerRating(this.reserveId, rating);
                    Navigator.pop(context);*/
                          ratingDialogBloc.ratingSink.add(rating);
                          this.rating = rating;
                        },
                      )),
                  Container(
                      margin: EdgeInsets.fromLTRB(20, 0, 20, 20),
                      child: TextField(
                          controller: _commentController,
                          autocorrect: false,
                          enableSuggestions: false,
                          keyboardType: TextInputType.name,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.all(15.0),
                            hintText: "Escribe tu comentario...",
                            hintStyle:
                            TextStyle(color: ColorsApp.lightGray),
                            filled: true,
                            fillColor: Colors.white,
                            enabledBorder: OutlineInputBorder(
                              borderRadius:
                              BorderRadius.all(Radius.circular(8.0)),
                              borderSide: BorderSide(
                                  color: ColorsApp.purple, width: 1),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius:
                              BorderRadius.all(Radius.circular(8.0)),
                              borderSide: BorderSide(
                                  color: ColorsApp.purple, width: 1),
                            ),
                          ))),
                  StreamBuilder(
                      initialData: false,
                      stream: ratingDialogBloc.isRated,
                      builder: (context, snapshot) {
                        return Container(
                            width: double.infinity,
                            height: 50,
                            margin: EdgeInsets.fromLTRB(20, 0, 20, 20),
                            child: RaisedButton(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0)),
                              color: snapshot.data ? ColorsApp.purple : ColorsApp.purple.withOpacity(0.5),
                              child: Text("Envíar",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.bold)),
                              onPressed: () {
                                if (snapshot.data) {
                                  //Navigator.of(context).pop(true);
                                  FocusScope.of(context).unfocus();
                                  _dialogPresenter.registerRating(this.reserveId, this.fieldId, _commentController.text, this.rating);
                                }
                              },
                            ));
                      })
                ],
              )
          )
        ),
      );

  @override
  hideLoading() {
    Navigator.pop(context);
  }

  @override
  showLoading() {
    DialogHelper.loading(context);
  }

  @override
  onError(String message) {
    DialogHelper.exit(context, Strings.rateField, message);
  }

  /*@override
  onSuccessRated() {
    ratingDialogDelegate.updateMyReserves();
  }*/

  @override
  onNoContent() async {
    var result =
        await DialogHelper.exit(context, Strings.error, Strings.sessionExpired);
    if (result == true) {
      ratingDialogBloc.dispose();
      MiPichanga.logout(context);
    }
  }

  @override
  onSuccess() {
    ratingDialogBloc.dispose();
    Navigator.pop(context);
  }
}
