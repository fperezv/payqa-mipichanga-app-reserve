import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:mi_pichanga/app/ui/view/field_detail/information/field_information_detail.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';

import 'delegate/field_detail.row.delegate.dart';

class FieldDetailRow extends StatelessWidget {
  FieldResponse field;
  FieldResponse fieldDetail;
  bool isFavorite;
  FieldDetailRowDelegate delegate;

  FieldDetailRow({this.field, this.isFavorite, this.delegate, this.fieldDetail});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                margin: EdgeInsets.all(20.0),
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        child: CircleAvatar(
                          backgroundColor: Colors.grey,
                          backgroundImage: field.photo != null
                              ? Image.memory(
                                      Base64Decoder().convert(field.photo))
                                  .image
                              : null,
                        )),
                    GestureDetector(
                      child: Image.asset(
                          isFavorite ? Resources.heart_on : Resources.heart_off,
                          width: 20,
                          height: 20),
                      onTap: () {
                        delegate.chooseFavorite();
                      },
                    )
                  ],
                ),
              ),
              Expanded(
                child: Container(
                    //alignment: Alignment.topLeft,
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
                        Text(field.division.name, textAlign: TextAlign.start),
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
                            Spacer(),
                            Visibility(
                              visible: fieldDetail != null,
                              child: GestureDetector(
                                child: Container(
                                    margin: EdgeInsets.only(left: 20, right: 20),
                                    child: Image.asset(Resources.plus,
                                        height: 20, width: 20)
                                ),
                                onTap: () {
                                  //DialogHelper.toReserveDetail(context, fieldDetail);
                                  Navigator.push(context, FieldInformationDetailPage.route(fieldDetail));
                                },
                              )
                            )
                          ],
                        )
                      ],
                    )),
              )
            ],
          ),
          Container(
            color: Colors.grey,
            height: 0.3,
          )
        ],
      ),
    );
  }
}
