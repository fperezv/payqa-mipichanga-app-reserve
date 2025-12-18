import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/strings.dart';

class AvailableHoursDialog extends StatefulWidget {
  String title;
  List<String> hours;
  final void Function(List<String> selected) onSelected;

  AvailableHoursDialog({this.title, this.hours, this.onSelected});

  @override
  _AvailableHoursDialogState createState() => _AvailableHoursDialogState(
      title: title, hours: hours, onSelected: onSelected);
}

class _AvailableHoursDialogState extends State<AvailableHoursDialog> {
  String title;
  List<String> hours;
  List<String> _selectedHours;
  final void Function(List<String> selected) onSelected;

  _AvailableHoursDialogState({this.title, this.hours, this.onSelected});

  Map<String, bool> valuesHours = {};

  @override
  void initState() {
    super.initState();

    hours.forEach((s) {
      valuesHours[s] = false;
    });

  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      elevation: 0,
      child: _buildChild(context, title, hours),
    );
  }

  _buildChild(BuildContext context, String title, List<String> hours) =>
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
              padding: EdgeInsets.only(top: 20),
              height: 350,
              child: NotificationListener<OverscrollIndicatorNotification>(
                  onNotification: (overscroll) {
                    overscroll.disallowGlow();
                    return;
                  },
                  child: ListView(
                    children: valuesHours.keys.map((String key) {
                      return new CheckboxListTile(
                        title: Text(key),
                        activeColor: ColorsApp.purple,
                        controlAffinity: ListTileControlAffinity.leading,
                        value: valuesHours[key],
                        onChanged: (bool value) {
                          setState(() {
                            valuesHours[key] = value;
                            _selectedHours = [];
                            valuesHours.forEach((key, value) {
                              if (value == true) {
                               _selectedHours.add(key);
                              }
                            });
                          });
                        },
                      );
                    }).toList(),
                  )
              )
            ),
            Row(
              children: [
                Expanded(
                    flex: 1,
                    child: Container(
                        margin: EdgeInsets.only(top: 20, bottom: 20, left: 20),
                        height: 50,
                        child: FlatButton(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            side: BorderSide(
                                color: ColorsApp.purple, width: 3),
                          ),
                          textColor: ColorsApp.purple,
                          color: Colors.transparent,
                          child: AutoSizeText(
                            Strings.back,
                            style: TextStyle(
                                fontSize: 14.0, fontWeight: FontWeight.bold),
                            maxLines: 1,
                            minFontSize: 12.0,
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ))),
                Padding(padding: EdgeInsets.only(right: 10)),
                Expanded(
                  flex: 1,
                  child: Container(
                    margin: EdgeInsets.only(top: 20, bottom: 20, right: 20),
                    height: 50,
                    child: FlatButton(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0)),
                      textColor: Colors.white,
                      color: ColorsApp.purple,
                      child: Text(
                        Strings.accept,
                        style: TextStyle(
                            fontSize: 14.0, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        onSelected(_selectedHours);
                      },
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      );
}
