import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html_view/flutter_html_view.dart';
import 'package:mi_pichanga/app/model/app_information.model.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/strings.dart';

class PoliticDialog extends StatelessWidget {
  String title;
  String description;

  PoliticDialog(this.title, this.description);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      elevation: 0,
      child: _buildChild(context, title, description),
    );
  }

  _buildChild(BuildContext context, String title, String description) =>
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
            Expanded(
              child: Container(
                margin: EdgeInsets.all(20),
                child: FutureBuilder(
                  future: AppInformationModel.getPoliticInfo(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return HtmlView(
                        data: snapshot.data,
                      );
                    } else {
                      return HtmlView(data: "");
                    }
                  },
                ),
              ),
            ),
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
                  onPressed: () {
                    Navigator.of(context).pop(true);
                  },
                ))
          ],
        ),
      );
}
