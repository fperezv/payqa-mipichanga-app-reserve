import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/district.response.dart';

class DistrictsDialog extends StatefulWidget {
  String title;
  List<DistrictResponse> districts;
  final void Function(List<String> selected) onSelected;

  DistrictsDialog({this.title, this.districts, this.onSelected});

  @override
  _DistrictsDialogState createState() => _DistrictsDialogState(
      title: title, districts: districts, onSelected: onSelected);
}

class _DistrictsDialogState extends State<DistrictsDialog> {
  String title;
  List<DistrictResponse> districts;
  List<String> _selectedDistricts;
  final void Function(List<String> selected) onSelected;

  _DistrictsDialogState({this.title, this.districts, this.onSelected});

  Map<String, bool> valuesDistricts = {};

  @override
  void initState() {
    super.initState();

    districts.forEach((d) {
      valuesDistricts[d.name] = false;
    });

  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      elevation: 0,
      child: _buildChild(context, title, districts),
    );
  }

  _buildChild(BuildContext context, String title,
          List<DistrictResponse> districts) =>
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
                      children: valuesDistricts.keys.map((String key) {
                        return new CheckboxListTile(
                          title: Text(key),
                          activeColor: ColorsApp.purple,
                          controlAffinity: ListTileControlAffinity.leading,
                          value: valuesDistricts[key],
                          onChanged: (bool value) {
                            setState(() {
                              valuesDistricts[key] = value;
                              _selectedDistricts = [];
                              valuesDistricts.forEach((key, value) {
                                if (value == true) {
                                  _selectedDistricts.add(key);
                                }
                              });
                            });
                          },
                        );
                      }).toList(),
                    )
                )
                /*ListView(
                  children: [
                    CheckboxGroup(
                        activeColor: ColorsApp.purple,
                        labels: districts.map((e) => e.name).toSet().toList(),
                        onSelected: (checked) {
                          _selectedDistricts = checked;
                        })
                  ],
                )*/),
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
                          child: Text(
                            Strings.back,
                            style: TextStyle(
                                fontSize: 14.0, fontWeight: FontWeight.bold),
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
                        onSelected(_selectedDistricts);
                        Navigator.pop(context);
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
