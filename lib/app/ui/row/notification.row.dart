import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mi_pichanga/data/rr/response/notification.response.dart';

class NotificationRow extends StatelessWidget {
  NotificationResponse notification;

  NotificationRow({this.notification});

  @override
  Widget build(BuildContext context) {
    return Container(
        color: Colors.white,
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                      margin: EdgeInsets.only(
                          top: 15, bottom: 15, left: 20, right: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(notification.description,
                              textAlign: TextAlign.start,
                              style: TextStyle(fontWeight: FontWeight.bold))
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
        ));
  }
}
