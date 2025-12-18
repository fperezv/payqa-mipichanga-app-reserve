import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';

class FieldRow extends StatelessWidget {
  FieldResponse field;

  FieldRow({this.field});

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
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(shape: BoxShape.circle),
                  child: CircleAvatar(
                    backgroundColor: Colors.grey,
                    backgroundImage: field.photo != null
                        ? Image.memory(Base64Decoder().convert(field.photo))
                            .image
                        : null,
                  )),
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
                        )
                      ],
                    )),
              ),
              Container(
                  margin: EdgeInsets.all(20.0),
                  child: Image.asset(Resources.back_reverse_purple,
                      height: 20, width: 20)),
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
