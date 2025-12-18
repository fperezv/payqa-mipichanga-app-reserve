import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';

import 'delegate/favorite_field_detail.row.delegate.dart';

class FavoriteFieldDetailRow extends StatelessWidget {
  FieldResponse field;
  bool isDetail;
  bool isFavorite;

  FavoriteFieldDetailRowDelegate delegate;

  FavoriteFieldDetailRow(
      {this.field, this.isDetail, this.delegate, this.isFavorite});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Row(
        children: [
          Container(
            margin: EdgeInsets.all(20.0),
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: Colors.grey),
                    child: null),
                GestureDetector(
                  child: Image.asset(
                      isFavorite ? Resources.heart_on : Resources.heart_off,
                      width: 20,
                      height: 20),
                  onTap: () {
                    if (isDetail) {
                      delegate.chooseFavorite();
                    }
                  },
                )
              ],
            ),
          ),
          Expanded(
            child: Container(
                margin: EdgeInsets.only(top: 15, bottom: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      field.name,
                      textAlign: TextAlign.start,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(field.location.name, textAlign: TextAlign.start),
                    Text(field.location.district.name,
                        textAlign: TextAlign.start),
                    Text(
                        (field.division.quantity ~/ 2).toString() +
                            " x " +
                            (field.division.quantity ~/ 2).toString(),
                        textAlign: TextAlign.start),
                    Row(
                      children: [
                        RatingBar.builder(
                          initialRating: field.rating,
                          minRating: 1,
                          direction: Axis.horizontal,
                          allowHalfRating: true,
                          itemCount: 5,
                          itemPadding: EdgeInsets.all(0),
                          itemBuilder: (context, _) => Icon(
                            Icons.star,
                            color: Colors.lightGreenAccent,
                          ),
                          ignoreGestures: true,
                          itemSize: 25,
                          onRatingUpdate: (double value) {},
                        ),
                        /*Spacer(),
                        GestureDetector(
                          child: Container(
                              margin: EdgeInsets.only(left: 20, right: 20),
                              child: Image.asset(Resources.plus,
                                  height: 20, width: 20)
                          ),
                          onTap: () {

                          },
                        )*/
                      ],
                    )
                  ],
                )),
          ),
          Visibility(
            visible: !isDetail,
            child: Container(
                margin: EdgeInsets.all(20.0),
                child: Image.asset(Resources.back_reverse_purple,
                    height: 20, width: 20)),
          )
        ],
      ),
    );
  }
}
