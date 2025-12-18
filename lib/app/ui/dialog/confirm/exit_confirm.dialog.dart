import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/strings.dart';

class ExitConfirmDialog extends StatelessWidget {
  String title;
  String description;
  String image;
  Function completion;

  ExitConfirmDialog(this.title, this.description, this.image, this.completion);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      elevation: 0,
      child: _buildChild(context, title, description, image),
    );
  }

  _buildChild(BuildContext context, String title, String description,
          String image) =>
      Container(
        decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.all(Radius.circular(10))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              alignment: Alignment.center,
              child: Padding(
                  padding: EdgeInsets.all(18.0),
                  child: Text(
                    title,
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
            Container(
                margin: EdgeInsets.all(20),
                child: Column(
                  children: <Widget>[
                    Container(
                      margin: image == null
                          ? null
                          : EdgeInsets.only(left: 20, right: 20, bottom: 20),
                      child: image == null
                          ? null
                          : Image.asset(image, height: 80, width: 80),
                    ),
                    Text(
                      description,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                      ),
                    ),
                  ],
                )),
            Container(
                width: double.infinity,
                height: 50,
                margin: EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: RaisedButton(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0)),
                  color: ColorsApp.purple,
                  child: Text(Strings.accept,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.0,
                          fontWeight: FontWeight.bold)),
                  onPressed: () async {
                    Navigator.of(context).pop(true);
                    if (completion != null) {
                      await completion();
                    }
                  },
                ))
          ],
        ),
      );
}
